pub const camera = @This();
pub const Camera = @This().Type;
const msys  = @import("msys");
const mcam  = @import("mcam");
const minp  = @import("minp");


pub const Type = struct {
  data   :Type.Data   = .{},
  keys   :Type.Keys   = .{},
  update :Type.Update = camera.update_default,

  pub const Data = mcam.Camera;

  pub const Keys = struct {
    forward :msys.Input.Key = .w,
    left    :msys.Input.Key = .a,
    back    :msys.Input.Key = .s,
    right   :msys.Input.Key = .d,
    up      :msys.Input.Key = .space,
  };

  pub const Update = *const fn (C :*Type, input :*const minp.Manager) void;
};


pub fn direction (keyboard :*const minp.Keyboard, keys :Type.Keys) minp.Vector {
  const shift = keyboard.active(.shift_L) or keyboard.active(.shift_R);
  var move :minp.Vector = .create(0, 0, 0, 0);
  if (keyboard.active(keys.left))          move = move.add(.create(-1, 0, 0, 0));
  if (keyboard.active(keys.right))         move = move.add(.create( 1, 0, 0, 0));
  if (keyboard.active(keys.back))          move = move.add(.create( 0,-1, 0, 0));
  if (keyboard.active(keys.forward))       move = move.add(.create( 0, 1, 0, 0));
  if (keyboard.active(keys.up) and !shift) move = move.add(.create( 0, 0, 1, 0));
  if (keyboard.active(keys.up) and  shift) move = move.add(.create( 0, 0,-1, 0));
  return move;
}

pub fn update_default (C :*camera.Type, input :*const minp.Manager) void {
  mcam.camera.update_default_rotation(&C.data, input.mouse.change);
  mcam.camera.update_default_position(&C.data, camera.direction(&input.key, C.keys));
}
