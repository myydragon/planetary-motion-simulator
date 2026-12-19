module verlet
  use newton_forces
  use acceleration
  implicit none
  contains
  function next(num, old, t) result(new)
    real((selected_real_kind(20,100))) :: t, dt, old(num,7), new(num,7), forces_old(num,3)
    real((selected_real_kind(20,100))) :: forces_new(num,3), accelerations_old(num,3), accelerations_new(num,3)
    integer(16) :: num
    
    dt = t * 24 * 60 * 60 ! converting from days to seconds
    ! the old forces and accelerations by calling acceleration and forces_mod
    forces_old = nf(num, old)
    accelerations_old = a(num, old, forces_old)
    
    ! the masses stay the same
    new(:,1) = old(:,1)
    
    ! the new positions
    new(:,2:4) = old(:,2:4) + old(:,5:7)*dt + 1.0/2*accelerations_old(:,1:3)*dt**2
    
    ! the forces and accelerations of the new positions by calling acceleration and forces_mod
    forces_new = nf(num, new)
    accelerations_new = a(num, new, forces_new)
    
    ! the new velocities
    new(:,5:7) = old(:,5:7) + 1.0/2*(accelerations_old(:,1:3) + accelerations_new(:,1:3))*dt
    
  end function next
end module verlet
