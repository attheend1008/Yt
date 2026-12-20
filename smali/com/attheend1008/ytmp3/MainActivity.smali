.class public Lcom/attheend1008/ytmp3/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field private urlField:Landroid/widget/EditText;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x20
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "YouTube to MP3"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v3, 0x41b00000    # 22.0f
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/EditText;
    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/attheend1008/ytmp3/MainActivity;->urlField:Landroid/widget/EditText;
    const-string v3, "YouTube URL"
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "Setup Termux"
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const-string v4, "setup"
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "Download MP3"
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const-string v4, "download"
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;
    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v4, "Install Termux from F-Droid first. Files are saved in Download/YT-MP3."
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object v4
    invoke-direct {p0, v4}, Lcom/attheend1008/ytmp3/MainActivity;->handleIntent(Landroid/content/Intent;)V
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V
    invoke-direct {p0, p1}, Lcom/attheend1008/ytmp3/MainActivity;->handleIntent(Landroid/content/Intent;)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :tag_ok
    return-void

    :tag_ok
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "setup"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :check_download
    invoke-direct {p0}, Lcom/attheend1008/ytmp3/MainActivity;->setupTermux()V
    return-void

    :check_download
    const-string v2, "download"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :done
    iget-object v1, p0, Lcom/attheend1008/ytmp3/MainActivity;->urlField:Landroid/widget/EditText;
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v2
    if-nez v2, :has_url
    const-string v2, "Enter a YouTube URL"
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    return-void

    :has_url
    invoke-direct {p0, v1}, Lcom/attheend1008/ytmp3/MainActivity;->downloadUrl(Ljava/lang/String;)V

    :done
    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 6
    if-nez p1, :has_intent
    return-void

    :has_intent
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :action_ok
    return-void

    :action_ok
    const-string v1, "android.intent.action.SEND"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_view
    const-string v1, "android.intent.extra.TEXT"
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/attheend1008/ytmp3/MainActivity;->extractUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :done
    iget-object v2, p0, Lcom/attheend1008/ytmp3/MainActivity;->urlField:Landroid/widget/EditText;
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    invoke-direct {p0, v1}, Lcom/attheend1008/ytmp3/MainActivity;->downloadUrl(Ljava/lang/String;)V
    return-void

    :check_view
    const-string v1, "android.intent.action.VIEW"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done
    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :done
    iget-object v2, p0, Lcom/attheend1008/ytmp3/MainActivity;->urlField:Landroid/widget/EditText;
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    invoke-direct {p0, v1}, Lcom/attheend1008/ytmp3/MainActivity;->downloadUrl(Ljava/lang/String;)V

    :done
    return-void
.end method

.method private extractUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    if-nez p1, :ok
    const/4 v0, 0x0
    return-object v0

    :ok
    const-string v0, "\\s+"
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x0

    :loop
    if-ge v3, v2, :not_found
    aget-object v4, v1, v3
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    const-string v5, "youtu"
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v5
    if-eqz v5, :next
    const-string v5, "http"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :next
    return-object v4

    :next
    add-int/lit8 v3, v3, 0x1
    goto :loop

    :not_found
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    const-string v5, "http"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :none
    return-object v4

    :none
    const/4 v0, 0x0
    return-object v0
.end method

.method private setupTermux()V
    .locals 3

    const-string v0, "pkg update -y && pkg install -y python ffmpeg && pip install -U yt-dlp && termux-setup-storage && cat > ~/ytmp3.sh << 'EOF'\n#!/data/data/com.termux/files/usr/bin/bash\nGREEN='\\033[0;32m'\nRED='\\033[0;31m'\nNC='\\033[0m'\nURL=\"$1\"\nif [ -z \"$URL\" ]; then echo -e \"${RED}Usage: ./ytmp3.sh URL${NC}\"; exit 1; fi\nOUT_DIR=\"$HOME/storage/downloads/YT-MP3\"\nmkdir -p \"$OUT_DIR\"\necho -e \"${GREEN}Downloading MP3...${NC}\"\nyt-dlp -x --audio-format mp3 --audio-quality 0 --embed-thumbnail --embed-metadata --no-playlist --restrict-filenames -o \"$OUT_DIR/%(title)s.%(ext)s\" \"$URL\"\nif [ $? -eq 0 ]; then termux-toast \"MP3 Downloaded\"; else pip install -U yt-dlp; yt-dlp -x --audio-format mp3 --audio-quality 0 --no-playlist -o \"$OUT_DIR/%(title)s.%(ext)s\" \"$URL\"; fi\nEOF\nchmod +x ~/ytmp3.sh"

    invoke-direct {p0, v0}, Lcom/attheend1008/ytmp3/MainActivity;->runTermux(Ljava/lang/String;)V

    const-string v1, "Termux setup started"
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method private downloadUrl(Ljava/lang/String;)V
    .locals 4

    invoke-direct {p0, p1}, Lcom/attheend1008/ytmp3/MainActivity;->shellQuote(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "mkdir -p ~/bin && cat > ~/bin/termux-url-opener << 'EOF'\n#!/data/data/com.termux/files/usr/bin/bash\n~/ytmp3.sh \"$1\"\nEOF\nchmod +x ~/bin/termux-url-opener && ~/ytmp3.sh "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1

    invoke-direct {p0, v1}, Lcom/attheend1008/ytmp3/MainActivity;->runTermux(Ljava/lang/String;)V

    const-string v2, "Download started in Termux"
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method private shellQuote(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    const-string v0, "'"
    const-string v1, "'\"'\"'"
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v0, "'"
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    return-object v2
.end method

.method private runTermux(Ljava/lang/String;)V
    .locals 8

    new-instance v0, Landroid/content/ComponentName;
    const-string v1, "com.termux"
    const-string v2, "com.termux.app.RunCommandService"
    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;
    const-string v2, "com.termux.RUN_COMMAND"
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v2, "/data/data/com.termux/files/usr/bin/bash"
    const-string v3, "com.termux.RUN_COMMAND_PATH"
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x2
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0x0
    const-string v4, "-lc"
    aput-object v4, v2, v3
    const/4 v3, 0x1
    aput-object p1, v2, v3

    const-string v3, "com.termux.RUN_COMMAND_ARGUMENTS"
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;
    const-string v3, "com.termux.RUN_COMMAND_WORKDIR"
    const-string v4, "/data/data/com.termux/files/home"
    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v3, "com.termux.RUN_COMMAND_BACKGROUND"
    const/4 v4, 0x1
    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    return-void
.end method

.method private launchTermuxFallback(Landroid/content/Intent;)V
    .locals 4
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.MAIN"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "com.termux"
    const-string v2, "com.termux.app.TermuxActivity"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/high16 v1, 0x10000000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_start
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Ljava/lang/RuntimeException; {:try_start .. :try_end} :missing
    return-void

    :missing
    const-string v1, "Termux is not installed or the RUN_COMMAND permission was denied"
    const/4 v2, 0x1
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void
.end method
