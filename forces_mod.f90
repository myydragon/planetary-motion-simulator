module newton_forces
  use constants
  implicit none
  contains
    function nf(num, objects) result(forces)
      real(selected_real_kind(20,100)) :: objects(num,7), forces(num,3)
      integer(16) :: i, j, num
      
      forces = 0.0
      
      do i=1,num ! the planet we're observing
        do j=1,num ! the planet whose 
          if (i==j) then ! if it's the same planet, skip
          else
            if (objects(i,2)-objects(j,2) == 0) then 
              forces(i,1) = 0
            else
              forces(i,1) = forces(i,1) + g*objects(i,1)*objects(j,1)/(objects(i,2)-objects(j,2))**2
            end if
            if (objects(i,3)-objects(j,3) == 0) then 
              forces(i,2) = 0
            else
              forces(i,2) = forces(i,2) + g*objects(i,1)*objects(j,1)/(objects(i,3)-objects(j,3))**2
            end if
            if (objects(i,4)-objects(j,4) == 0) then 
              forces(i,3) = 0
            else
              forces(i,3) = forces(i,3) + g*objects(i,1)*objects(j,1)/(objects(i,4)-objects(j,4))**2
            end if
          end if
        end do
      end do
      
    end function nf
end module newton_forces
