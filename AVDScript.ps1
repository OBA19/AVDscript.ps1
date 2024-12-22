Install-Module -Name Az.Accounts -RequiredVersion 2.2.3

C:\Users\JERRY\Desktop\Automate\AVD
Connect-Azaccount

#AzureandAIShow to change subscription use the id or name
Set-AzContext -Subscription name or id

#You can also use
Select-AzSubscription name or id

#To check if you are logged in
Get-AzContext

#Module to get resource account
Install-Module Az.Resources 
Import-Module Az.Resources

#to get the resource group in th subscription
Get-AzResourceGroup 

Get-AzWvdHostPool -ResourceGroupName AVD-RG -Name AVDPool

$hostpoolID = (Get-AzWvdHostPool -ResourceGroupName AVD-RG -Name AVDPool).id

#Create an Application Group
New-AzWvdApplicationGroup -Name "Character Map" -FriendlyName "Character Map" -ApplicationGroupType 'RemoteApp' -HostPoolArmPath $hostpoolID -Location EastUS -ResourceGroupName AVD-RG

Get-AzWvdApplicationGroup

#Assigned user to App Group
New-AzRoleAssignment -SignInName venus@abcofcloud.cloud -RoleDefinitionName "Desktop Virtualization User" -ResourceName "Character Map" -ResourceGroupName AVD-RG -ResourceType 'Microsoft.DesktopVirtualization/applicationGroups'

New-AzWvdApplication -AppAlias "charactermap" -ApplicationGroupName "Character Map" -Name "Character Map" -ResourceGroupName AVD-RG -CommandLineSetting Allow
 
#Get the neccessary information needed to for creating the app
Get-AzWvdStartMenuItem -ApplicationGroupName "Character Map" -ResourceGroupName AVD-RG | Select-Object AppAlias, FilePath | Format-Table

New-AzWvdApplication -GroupName "Character Map" -ResourceGroupName AVD-RG -Name "Character Map" -FilePath "C:\Windows\system32\charmap.exe" -IconPath "C:\Windows\system32\charmap.exe" -IconIndex "0" -CommandLineSetting 'Allow' -ShowInPortal

#Add Microsoft Edge
New-AzWvdApplication -AppAlias "microsoftedge" -ApplicationGroupName "Character Map" -Name "MicrosoftEdge" -ResourceGroupName AVD-RG -CommandLineSetting Allow

New-AzWvdApplication -GroupName "Character Map" -ResourceGroupName AVD-RG -Name "MicrosoftEdge" -FilePath "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" -IconPath "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" -IconIndex "0" -CommandLineSetting 'Allow' -ShowInPortal

Get-AzWvdApplication -GroupName "Character Map" -ResourceGroupName AVD-RG

#Map the RemoteApp created to the Remote APP Group
$RemoteAppID = (Get-AzWvdApplicationGroup -ResourceGroupName AVD-RG -Name "Character Map").id

#Add the App Group to the WorkSpace
Register-AzWvdApplicationGroup -ResourceGroupName AVDWorkspace-RG -WorkspaceName WorkspaceDev -ApplicationGroupPath $RemoteAppID

 
