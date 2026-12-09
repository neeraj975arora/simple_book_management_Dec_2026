
@description('Globally unique storage account name')
@minLength(3)
@maxLength(24)
param storageName string 

@description('Azure region')
param location string = 'eastus'

var skuName = 'Standard_LRS'

var tags = {
  owner: 'intern'
  purpose: 'book-management'
}

// Create Storage Account
resource storage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  sku: {
    name: skuName
  }
  kind: 'StorageV2'
  tags: tags
  properties: {
    accessTier: 'Hot'
    allowBlobPublicAccess: false
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
  }
}

// Static website settings must be configured using Azure CLI or a deployment script.
// Blob service resource declarations do not expose staticWebsite as a Bicep property.

// Output resource details
output storageId string = storage.id
output blobEndpoint string = storage.properties.primaryEndpoints.blob
output websiteUrl string = storage.properties.primaryEndpoints.web
