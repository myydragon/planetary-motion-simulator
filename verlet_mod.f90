module verlet
  use newton_forces
  use acceleration
  implicit none
  contains
  function next(num, old, t) result(new)
    real((selected_real_kind(20,100))) :: t, old(num,7), new(num,7), forces_old(num,3)
    real((selected_real_kind(20,100))) :: forces_new(num,3), accelerations_old(num,3), accelerations_new(num,3)
    integer(16) :: num, j, k, c, d
    
    forces_old = nf(num, old)
    accelerations_old = a(num, old, forces_old)
    
    print *, "it's alive!"
    ! 
    do j=1,num
      new(j,1) = old(j,1)
      do k=2,4
        new(j,k) = old(j,k) + old(j,k+3)*t + 1/2*accelerations_old(j,k-1)*t**2
      end do
    end do
    
    print *, "still alive!"
    
    forces_new = nf(num, new)
    accelerations_new(c,d) = forces_new(c,d)/old(c,1)

    print *, "wait that worked"

    do j=1,num
      do k=5,7
        new(j,k) = old(j,k) + 1/2*(accelerations_old(j,k-4) + accelerations_new(j,k-4))*t
      end do
    end do
    
  end function next
end module verlet
