program solar_system
  use newton_forces
  use acceleration
  use verlet
  implicit none
  real(selected_real_kind(20,100)) :: time, step
  integer(kind=16) :: num, i, steps, checkup
  real(selected_real_kind(20,100)), allocatable :: objects(:,:), forces(:,:), accelerations(:,:)
  
  ! number
  ! length of simulation, number of steps
  ! checkup
  ! mass, x, y, z, vx, vy, vz
  
  
  
  ! reading the number of objects and allocating the array holding their information accordingly
  read (*,*) num
  print *, num
  allocate(objects(num,7))
  allocate(forces(num,3))
  allocate(accelerations(num,3))
  print *, size(objects)
  
  ! reading the total length of the simulation and the number of steps, assigning them and calculating the size of each step
  read (*,*) time, steps
  step = time/steps
  print *, time, steps, step
  
  ! reading how often to print how the code is doing
  read (*,*) checkup
  print *, checkup
  
  ! going through the lines of the file for the object's properties and assigns them to the array
  do i=1,num
    read (*,*) objects(i,1),objects(i,2),objects(i,3),objects(i,4),objects(i,5),objects(i,6),objects(i,7)
    objects(i,1) = objects(i,1)*10.0**24
    objects(i,2) = objects(i,2)*10.0**9
    objects(i,3) = objects(i,3)*10.0**9
  end do
  print *, objects
  print *, "sun:"
  print *, objects(1,:)
  print *, "earth:"
  print *, objects(2,:)
  
  
  
  
  
  ! the forces the objects cause on each other
  
  print *, "forces here"
  forces = nf(num, objects)
  print *
  print *, "sun forces"
  print *, forces(1,:)
  print *, "earth forces"
  print *, forces(2,:)
  print *, "mars forces"
  print *, forces(3,:)
  
  
  
  
  ! the accelerations
  
  print *, "accelerations here"
  accelerations = a(num, objects, forces)
  print *
  print *, accelerations(1,:)
  print *, accelerations(2,:)
  
  
  
  
  ! the algorithm
  
  
  objects = next(num,objects,step)
  !print *, objects
  
  
  
  
end program solar_system
