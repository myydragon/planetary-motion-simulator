program solar_system
  implicit none
  real :: a, b, time, step
  integer :: num, i, steps, checkup
  real, allocatable :: objects(:,:)
  
  ! number
  ! length of simulation, number of steps
  ! mass, x, y, z, vx, vy, vz
  
  ! reading the number of objects and allocating the array holding their information accordingly
  read (*,*) num
  print *, num
  allocate(objects(num,7))
  print *, size(objects)
  
  ! reading the total length of the simulation and the number of steps, assigning them and calculating the size of each step
  read (*,*) time, steps
  step = time/steps
  print *, time, steps, step
  
  read (*,*) checkup
  print *, checkup
  
  ! going through the lines of the file for the object's properties and assigns them to the array
  do i=1,num
    read (*,*) objects(i,1),objects(i,2),objects(i,3),objects(i,4),objects(i,5),objects(i,6),objects(i,7)
  end do
  print *, objects
  print *, objects(1,:)
  print *, objects(2,:)
end program solar_system
