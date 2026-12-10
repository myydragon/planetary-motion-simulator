module newton_forces
  use constants
  implicit none
  contains
    function nf(num, objects) result(forces)
      real(selected_real_kind(20,100)) :: objects(num,7), forces(num,3)
      integer(16) :: i, j, k, num
      
      forces = 0.0
      
      do i=1,num ! the planet we're observing
        do j=1,num ! the planet with it interacts
          if (i==j) then ! if it's the same planet, skip
          else
            do k=1,3 ! going through all the coordinates
              if (objects(i,k+1)-objects(j,k+1) == 0) then ! if they're on the same level on a coordinate, that component of the force is zero; the first column has the mass so k+1
              forces(i,k) = 0
              else ! otherwise, newton's law of gravitation
              forces(i,k) = forces(i,k) + g*objects(i,1)*objects(j,1)/(objects(i,k+1)-objects(j,k+1))**2
              end if
            end do
          end if
        end do
      end do
      
    end function nf
end module newton_forces
