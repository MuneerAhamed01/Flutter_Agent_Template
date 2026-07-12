import 'package:echo_core/echo_core.dart';
import 'package:test/test.dart';

void main() {
  group('PlayerMovementConfig', () {
    test('prototype provides positive tuning values', () {
      final config = PlayerMovementConfig.prototype();
      expect(config.walkSpeed, greaterThan(0));
      expect(config.runSpeed, greaterThan(config.walkSpeed));
      expect(config.gravity, greaterThan(0));
      expect(config.jumpVelocity, lessThan(0));
    });
  });

  group('PlayerMovementSystem', () {
    const config = PlayerMovementConfig(
      walkSpeed: 200,
      runSpeed: 360,
      gravity: 1000,
      jumpVelocity: -400,
      acceleration: 2000,
      deceleration: 2500,
      airControl: 0.6,
      terminalVelocity: 800,
      groundCheckDistance: 6,
      landingStateDuration: 0.1,
      groundVelocityThreshold: 40,
    );

    test('grounded horizontal input accelerates toward walk speed', () {
      const motion = PlayerMotionState(isGrounded: true);
      const input = PlayerInputSnapshot(horizontal: 1);

      final result = PlayerMovementSystem.integrate(
        motion: motion,
        input: input,
        config: config,
        dt: 0.5,
      );

      expect(result.motion.velocityX, greaterThan(0));
      expect(result.motion.velocityX, lessThanOrEqualTo(config.walkSpeed));
      expect(result.deltaX, greaterThan(0));
    });

    test('jump pressed while grounded launches upward', () {
      const motion = PlayerMotionState(isGrounded: true);
      const input = PlayerInputSnapshot(jumpPressed: true);

      final result = PlayerMovementSystem.integrate(
        motion: motion,
        input: input,
        config: config,
        dt: 1 / 60,
      );

      expect(result.motion.velocityY, config.jumpVelocity);
      expect(result.motion.isGrounded, isFalse);
    });

    test('gravity increases downward velocity while airborne', () {
      const motion = PlayerMotionState(velocityY: 0, isGrounded: false);
      const input = PlayerInputSnapshot.zero;

      final result = PlayerMovementSystem.integrate(
        motion: motion,
        input: input,
        config: config,
        dt: 0.1,
      );

      expect(result.motion.velocityY, greaterThan(0));
      expect(result.motion.velocityY, lessThanOrEqualTo(config.terminalVelocity));
    });

    test('ground contact zeroes downward velocity', () {
      const motion = PlayerMotionState(velocityY: 120, isGrounded: false);
      const contact = PlayerCollisionContact(ground: true);

      final next = PlayerMovementSystem.applyCollisionResponse(
        motion: motion,
        contact: contact,
        config: config,
      );

      expect(next.isGrounded, isTrue);
      expect(next.velocityY, 0);
    });

    test('ceiling contact zeroes upward velocity', () {
      const motion = PlayerMotionState(velocityY: -200, isGrounded: false);
      const contact = PlayerCollisionContact(ceiling: true);

      final next = PlayerMovementSystem.applyCollisionResponse(
        motion: motion,
        contact: contact,
        config: config,
      );

      expect(next.velocityY, 0);
    });
  });

  group('PlayerStateMachine', () {
    const config = PlayerMovementConfig(
      walkSpeed: 200,
      runSpeed: 360,
      gravity: 1000,
      jumpVelocity: -400,
      acceleration: 2000,
      deceleration: 2500,
      airControl: 0.6,
      terminalVelocity: 800,
      groundCheckDistance: 6,
      landingStateDuration: 0.1,
      groundVelocityThreshold: 40,
    );

    test('idle when grounded with no input', () {
      final machine = PlayerStateMachine();
      machine.update(
        motion: const PlayerMotionState(isGrounded: true, wasGrounded: true),
        input: PlayerInputSnapshot.zero,
        config: config,
        dt: 1 / 60,
      );
      expect(machine.current, PlayerState.idle);
    });

    test('walking when grounded with horizontal input', () {
      final machine = PlayerStateMachine();
      machine.update(
        motion: const PlayerMotionState(isGrounded: true, wasGrounded: true),
        input: const PlayerInputSnapshot(horizontal: 1),
        config: config,
        dt: 1 / 60,
      );
      expect(machine.current, PlayerState.walking);
    });

    test('running when run held', () {
      final machine = PlayerStateMachine();
      machine.update(
        motion: const PlayerMotionState(isGrounded: true, wasGrounded: true),
        input: const PlayerInputSnapshot(horizontal: 1, runHeld: true),
        config: config,
        dt: 1 / 60,
      );
      expect(machine.current, PlayerState.running);
    });

    test('jump when airborne with upward velocity', () {
      final machine = PlayerStateMachine();
      machine.update(
        motion: const PlayerMotionState(velocityY: -100, isGrounded: false),
        input: PlayerInputSnapshot.zero,
        config: config,
        dt: 1 / 60,
      );
      expect(machine.current, PlayerState.jump);
    });

    test('falling when airborne with downward velocity', () {
      final machine = PlayerStateMachine();
      machine.update(
        motion: const PlayerMotionState(velocityY: 50, isGrounded: false),
        input: PlayerInputSnapshot.zero,
        config: config,
        dt: 1 / 60,
      );
      expect(machine.current, PlayerState.falling);
    });

    test('landing on first grounded frame after air', () {
      final machine = PlayerStateMachine();
      machine.update(
        motion: const PlayerMotionState(
          velocityY: 80,
          isGrounded: true,
          wasGrounded: false,
        ),
        input: PlayerInputSnapshot.zero,
        config: config,
        dt: 1 / 60,
      );
      expect(machine.current, PlayerState.landing);
    });
  });

  group('PlayerMotionState', () {
    test('isJumping and isFalling are mutually exclusive when airborne', () {
      const jumping = PlayerMotionState(velocityY: -10, isGrounded: false);
      const falling = PlayerMotionState(velocityY: 10, isGrounded: false);

      expect(jumping.isJumping, isTrue);
      expect(jumping.isFalling, isFalse);
      expect(falling.isJumping, isFalse);
      expect(falling.isFalling, isTrue);
    });

    test('justLanded detects ground transition', () {
      const landed = PlayerMotionState(isGrounded: true, wasGrounded: false);
      const wasGrounded = PlayerMotionState(isGrounded: true, wasGrounded: true);

      expect(landed.justLanded, isTrue);
      expect(wasGrounded.justLanded, isFalse);
    });
  });
}
