{...}:{
users.users."jurij"={
    isNormalUser=true;
    description="Jurij Mahne";
    extraGroups=["networkmanager" "wheel" "rtkit"];
  };
 users.users."mateja" = {
    isNormalUser = true;
    description = "Mateja Strle";
    extraGroups = [ "networkmanager" "wheel" ];
  };
} 
