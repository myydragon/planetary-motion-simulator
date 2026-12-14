module newton_forces
  use constants
  implicit none
  contains
    function nf(num, objects) result(forces)
      real(selected_real_kind(20,100)) :: objects(num,7), forces(num,3), r, next(num,3), x
      integer(16) :: i, j, k, num
      
      forces = 0.0
      
      do i=1,num ! the planet we're observing
        do j=1,num ! the planet with it interacts
        
          if (i==j) then ! if it's the same planet, skip
          else
            r = sqrt((sum(objects(j,2:4)-objects(i,2:4))**2))
            do k=1,3
              x = (objects(j,k+1) - objects(i,k+1))
              forces(i,k) = forces(i,k) + g*objects(i,1)*objects(j,1) / (r)**(3/2) * x
            end do
          end if
          
        end do
      end do
      
    end function nf
end module newton_forces
