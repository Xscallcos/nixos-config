{...}:{
users.users."jurij"={
    isNormalUser=true;
    extraGroups=["networkmanager" "wheel" "rtkit"];
  };
 users.users."mateja" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" ];
  };
} 
