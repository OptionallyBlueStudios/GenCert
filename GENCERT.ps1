Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# --- Helper: Show Message Boxes ---
function Show-Help {
    param($topic)

    switch ($topic) {
        "KeyAlgorithm" {
            [System.Windows.Forms.MessageBox]::Show(
                "Key Algorithm Options:
- RSA: Widely used, good compatibility, can use longer key lengths (2048/4096).
- ECDSA: Newer, faster, smaller keys, but slightly less supported in older systems.

Use RSA if you want maximum compatibility. Use ECDSA for efficiency with modern systems.",
                "Help - Key Algorithm")
        }
        "CertType" {
            [System.Windows.Forms.MessageBox]::Show(
                "Certificate Type Options:
- CodeSigningCert: Used to sign software/scripts to prove authenticity.
- SSLServerAuthentication: For HTTPS/TLS on servers.
- DocumentEncryption: For encrypting files/documents.

Choose based on what you need the certificate for.",
                "Help - Certificate Type")
        }
        "HashAlgorithm" {
            [System.Windows.Forms.MessageBox]::Show(
                "Hash Algorithm Options:
- SHA256: Most commonly used, secure, widely accepted.
- SHA384 / SHA512: Stronger, but may be unnecessary for most uses.

Default: SHA256",
                "Help - Hash Algorithm")
        }
        "StoreLocation" {
            [System.Windows.Forms.MessageBox]::Show(
                "Certificate Store Options:
- Cert:\LocalMachine\My: Stores in Local Machine certificate store (accessible by all users, needs admin).
- Cert:\CurrentUser\My: Stores only in current user's certificate store.

Pick LocalMachine for system-wide use, CurrentUser for personal use.",
                "Help - Store Location")
        }
    }
}

# --- Form Setup ---
$form = New-Object System.Windows.Forms.Form
$form.Text = "Self-Signed Certificate Generator"
$form.Size = New-Object System.Drawing.Size(500, 450)
$form.StartPosition = "CenterScreen"

# Labels & Inputs
$lblSubject = New-Object System.Windows.Forms.Label
$lblSubject.Text = "Subject (CN=...):"
$lblSubject.Location = New-Object System.Drawing.Point(20,20)
$form.Controls.Add($lblSubject)

$txtSubject = New-Object System.Windows.Forms.TextBox
$txtSubject.Location = New-Object System.Drawing.Point(180,18)
$txtSubject.Width = 200
$txtSubject.Text = "CN=MySelfSignedCert"
$form.Controls.Add($txtSubject)

# Certificate Type Dropdown
$lblType = New-Object System.Windows.Forms.Label
$lblType.Text = "Certificate Type:"
$lblType.Location = New-Object System.Drawing.Point(20,60)
$form.Controls.Add($lblType)

$cmbType = New-Object System.Windows.Forms.ComboBox
$cmbType.Location = New-Object System.Drawing.Point(180,58)
$cmbType.Width = 200
$cmbType.Items.AddRange(@("CodeSigningCert","SSLServerAuthentication","DocumentEncryption"))
$cmbType.SelectedIndex = 0
$form.Controls.Add($cmbType)

$btnHelpType = New-Object System.Windows.Forms.Button
$btnHelpType.Text = "?"
$btnHelpType.Location = New-Object System.Drawing.Point(390,58)
$btnHelpType.Width = 30
$btnHelpType.Add_Click({ Show-Help "CertType" })
$form.Controls.Add($btnHelpType)

# Key Algorithm Dropdown
$lblAlgo = New-Object System.Windows.Forms.Label
$lblAlgo.Text = "Key Algorithm:"
$lblAlgo.Location = New-Object System.Drawing.Point(20,100)
$form.Controls.Add($lblAlgo)

$cmbAlgo = New-Object System.Windows.Forms.ComboBox
$cmbAlgo.Location = New-Object System.Drawing.Point(180,98)
$cmbAlgo.Width = 200
$cmbAlgo.Items.AddRange(@("RSA","ECDSA"))
$cmbAlgo.SelectedIndex = 0
$form.Controls.Add($cmbAlgo)

$btnHelpAlgo = New-Object System.Windows.Forms.Button
$btnHelpAlgo.Text = "?"
$btnHelpAlgo.Location = New-Object System.Drawing.Point(390,98)
$btnHelpAlgo.Width = 30
$btnHelpAlgo.Add_Click({ Show-Help "KeyAlgorithm" })
$form.Controls.Add($btnHelpAlgo)

# Key Length
$lblKeyLength = New-Object System.Windows.Forms.Label
$lblKeyLength.Text = "Key Length:"
$lblKeyLength.Location = New-Object System.Drawing.Point(20,140)
$form.Controls.Add($lblKeyLength)

$txtKeyLength = New-Object System.Windows.Forms.TextBox
$txtKeyLength.Location = New-Object System.Drawing.Point(180,138)
$txtKeyLength.Width = 200
$txtKeyLength.Text = "2048"
$form.Controls.Add($txtKeyLength)

# Hash Algorithm
$lblHash = New-Object System.Windows.Forms.Label
$lblHash.Text = "Hash Algorithm:"
$lblHash.Location = New-Object System.Drawing.Point(20,180)
$form.Controls.Add($lblHash)

$cmbHash = New-Object System.Windows.Forms.ComboBox
$cmbHash.Location = New-Object System.Drawing.Point(180,178)
$cmbHash.Width = 200
$cmbHash.Items.AddRange(@("SHA256","SHA384","SHA512"))
$cmbHash.SelectedIndex = 0
$form.Controls.Add($cmbHash)

$btnHelpHash = New-Object System.Windows.Forms.Button
$btnHelpHash.Text = "?"
$btnHelpHash.Location = New-Object System.Drawing.Point(390,178)
$btnHelpHash.Width = 30
$btnHelpHash.Add_Click({ Show-Help "HashAlgorithm" })
$form.Controls.Add($btnHelpHash)

# Validity
$lblValidity = New-Object System.Windows.Forms.Label
$lblValidity.Text = "Validity (Years):"
$lblValidity.Location = New-Object System.Drawing.Point(20,220)
$form.Controls.Add($lblValidity)

$txtValidity = New-Object System.Windows.Forms.TextBox
$txtValidity.Location = New-Object System.Drawing.Point(180,218)
$txtValidity.Width = 200
$txtValidity.Text = "1"
$form.Controls.Add($txtValidity)

# Store Location
$lblStore = New-Object System.Windows.Forms.Label
$lblStore.Text = "Store Location:"
$lblStore.Location = New-Object System.Drawing.Point(20,260)
$form.Controls.Add($lblStore)

$cmbStore = New-Object System.Windows.Forms.ComboBox
$cmbStore.Location = New-Object System.Drawing.Point(180,258)
$cmbStore.Width = 200
$cmbStore.Items.AddRange(@("Cert:\LocalMachine\My","Cert:\CurrentUser\My"))
$cmbStore.SelectedIndex = 0
$form.Controls.Add($cmbStore)

$btnHelpStore = New-Object System.Windows.Forms.Button
$btnHelpStore.Text = "?"
$btnHelpStore.Location = New-Object System.Drawing.Point(390,258)
$btnHelpStore.Width = 30
$btnHelpStore.Add_Click({ Show-Help "StoreLocation" })
$form.Controls.Add($btnHelpStore)

# --- Generate Button ---
$btnGenerate = New-Object System.Windows.Forms.Button
$btnGenerate.Text = "Generate Certificate"
$btnGenerate.Location = New-Object System.Drawing.Point(180,310)
$btnGenerate.Width = 200
$form.Controls.Add($btnGenerate)

# --- Output Box ---
$txtOutput = New-Object System.Windows.Forms.TextBox
$txtOutput.Multiline = $true
$txtOutput.Location = New-Object System.Drawing.Point(20,350)
$txtOutput.Width = 440
$txtOutput.Height = 50
$form.Controls.Add($txtOutput)

# --- Generate Certificate Action ---
$btnGenerate.Add_Click({
    try {
        $cert = New-SelfSignedCertificate `
            -Subject $txtSubject.Text `
            -Type $cmbType.Text `
            -KeyAlgorithm $cmbAlgo.Text `
            -KeyLength ([int]$txtKeyLength.Text) `
            -HashAlgorithm $cmbHash.Text `
            -CertStoreLocation $cmbStore.Text `
            -NotAfter (Get-Date).AddYears([int]$txtValidity.Text)

        $txtOutput.Text = "Certificate created!`r`nThumbprint: $($cert.Thumbprint)`r`nSubject: $($cert.Subject)`r`nValid To: $($cert.NotAfter)`r`nStore: $cmbStore.Text"
    }
    catch {
        $txtOutput.Text = "Error: $_"
    }
})

# --- Run Form ---
[void]$form.ShowDialog()
