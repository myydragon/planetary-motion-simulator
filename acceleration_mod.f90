module acceleration
  implicit none
  contains
    function a(num, objects, forces) result(as)
      real(selected_real_kind(20,100)) :: objects(num,7), forces(num,3), as(num,3)
      integer(16) :: i, num
      
      ! the acceleration for each object's each coordinate
      do i=1,3
          as(:,i) = forces(:,i)/objects(:,1)
      end do
      
      ! returns m*s^(-2)
      
    end function a
end module acceleration
