Delivery-date: Mon, 07 Dec 2026 08:33:52 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaTEO-007Dlj-0c
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 08:33:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 9D1FA201AEF
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 08:33:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="UveVGD/S";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=k1Sbo6hM;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796628832;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=yE1SS4kjMSfcpkay+lY4K0ReIkQNLVwulxKkjUnnLnM=;
	b=X9WTQ946yiUi8gI/17NCvAOCP5krPePLzjxUaJKO5AuDUH4/oX3FXN0HjLM0dP2iLcgPKb
	4kxn59fMX81Pv/1t+Rv/Tzk57PrS7D1yOYSO/NsLsIz5qiL0eH2JPeRP4nmFQfy9syEnGw
	vk6/d/xeuk850rprRqbL1mjlqszeHVhKqW16iUCgqPCow+xnrQNyY5bumkiuC8WprHECOa
	FIJB/IdHQKmChN99NjY3XBKk0fWEud9lQHHEgXIhjUy+iP/jcEeOHaNZoMR86Kw1XEBZt6
	UIhgLpLcZu4dZSKOUNhWOfDcdqrcvJwtXq7xCcofPN81KRiMkSPSTBIQRaE6Dg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796628832; a=rsa-sha256;
	cv=none;
	b=U7NjfPR2nolZw3ucM3VJZZjk46bSWrYakLboLrOo7JG3OgUnTRodQElLfUZFKONo80421F
	ecoLpota5AjXZgzUV5vciOjWn3rxucjY3a7K227a6zX1dQJIBNRajc2iAIPYPP5plo6QFa
	eroQi3E0m/qVm+1g44OQVHQ9ZR1a8Sdmz5Kx0zDgbT0mLnBdygiDw+9acZXZXMzzbOUVep
	LpgDZTuSeAVRsAEWKuQ5PVq6DMq9VfJgEL5jJTF70OLAko5oTYSvs7YpkSSc2Fr+eb65Bc
	2XxMN1bq1fafpjKqeqaHEuEQMT/B53OuQxTbqMGJg9HLBRegvDmadfIl0lV4lw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="UveVGD/S";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=k1Sbo6hM;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yE1SS4kjMSfcpkay+lY4K0ReIkQNLVwulxKkjUnnLnM=; b=UveVGD/SGrCsJs
	vanVuN8dNjZG5dI7alIEkEwcQW//kybbI4+ANa+yS6IMvBYUeYlt3iMvTF98yfuFiwxR6/u0HRpzy
	Pf5ezBTt+sq3Vj5XCXgxXpluPJL7VxnkN1TWmBwiinq/wV3nWlRaN7tOdvCthvLo8gd8B+AOqXF1d
	t76xxB1EI/wwYkbFGDdHog/1PuvVE/l+T6oFDGsyLnuE0UO1MV/PYSoPHsGvYW1StR+jODMKL/QBa
	m1Wq4tjhSWBOFl6usYP7ZcJYet8/5wHay4kuAhA1MF9ZjLMjAkph9kOnPwxLpq6qaLO8lrSpXQnzL
	JG+iBiQ5leeS6Rho7xrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDH-00000004oOH-0QBC;
	Mon, 07 Dec 2026 07:32:43 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDE-00000004oL9-1QX6
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 07:32:41 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2673425f8f.1
        for <barebox@lists.infradead.org>; Sun, 06 Dec 2026 23:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628758; x=1797233558; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yE1SS4kjMSfcpkay+lY4K0ReIkQNLVwulxKkjUnnLnM=;
        b=k1Sbo6hMwDGngKcKZN/TAAnMe/O3srpoACuLhq4mTKGKTImcxM0iCKwPcJFKoGL21r
         pQXl3WYqyiOcUJawEHsp/eASw9Q6QFMUCSbQmwyjwteMH7srEKoddpQpwEeHe1562XyH
         U1JHgxcTmJpVzL1jo9kk3xKVaue3tex+/MfR4YFTjfM9kLZFqT/3oVQTEpQLSr2NLsMf
         t/YuSqiazqex4NdqmqQWRMTO1ANVHN2CI1hmLjYylEHeV/PZEQJqymJ92m7lobfQNpDF
         NKOlVOlIftfHIeRhRJWqXSY4Z/DvtOvnSFt9Rl1WZNqe0hYnN5LvxVQVuJuYmzVKUrpa
         U7jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628758; x=1797233558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yE1SS4kjMSfcpkay+lY4K0ReIkQNLVwulxKkjUnnLnM=;
        b=b/WKB64744kZgVaIlVVxZ5KY0P0P+V0XzsJlDTjIF+gPLS/ITvy3E+iqFC5IaRpR+5
         ilnxPBvmzI2IMef5LBCdhAti36pAH8BsiKATJ+B7EOXxwCb6v3SSZ4ihrkJtFPe9ir8j
         a6BoPBk6Hqx1xFNmr/e+HwMuNV/8/m+TX9XozK4bDrO4uMwP4Y+jd9hab5BdNcemBIWe
         xD7IGw5CdkpiDR4EfRD/sYz2IjIzaTNDxpbBH31zFX4D6dHVeQTRLH592yfH5Zm8m58P
         ZR+TT67KRXabn6RMx8hyhXePM8Z/rVdb3TJu+Wg54BNzKdtvabEeEULEsRUQ3auGImXT
         FuLg==
X-Gm-Message-State: APuU4Z+M1LZGkRshH9m3Gi927WjpvoONlQvdxLOpP79sU14NctyQsM3C
	QVO2CIDDzJZKG4Kse8O2KgCkQ9CzSNH24zFYqyQrDjBihHux9kxVgiFJ3Rhd299c/LE=
X-Gm-Gg: AZFdTZcJa52Ikk787yucoqsi3QJJm7qiZ3IVrsT3V+QoaY99RhhyLpirgKdhXzPghSG
	C5u9w8MeSb7EkXutX3agQBPVRcf19s8C0MI/CrD1F7AQBvNwHlk2Z5C6skH7VVGWq3aB6Dm4W8P
	R2NpgrZe7CGC/c9yOUdwiILvSVmwEblnAgArEQ+UdQ0vfCiEQBrJ8j4IzRfKUZX7o//Ayvc91ht
	jt7FZyxF6QyInZPo+VXgDIRDQIayKCBkatNq/zfTESLhDmGyL7HQlWaszHj0EMkY6k/pEclIVtz
	s5eqwSIqjfpIPIE/yPZN/TrPRZ32xoj2KCpoCzwXWixqyPaFNi29DMr2JOvUCwF40Njsv9ZbQPP
	blIjPkpdNCQP9/hkG7wxaiAqDlYNfJkBSYb7qS+TZfjJxb0RGDvUSf2GqpaBGN38oVA4DMhIR1g
	t4sxlewVK7Ieup8YI1Bo5lzbrS+kGPSePtdnQAxhXk/Vdg9zmJtNtINisNOBFOjiDRTuHGUNv23
	qoI/Yb72gPgA7mnPzNVJ9xe3lkhcyLTKyG9Cd5MKrGfadIVKFM2/V3t3tEQCJbWWGia2IxuPK+8
	4kHl3iCI1cJKC7YBWr3o9MNVet3i8M3f28U52zI=
X-Received: by 2002:a05:600c:37cd:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbeb89471bmr210389465e9.7.1796628758303;
        Sun, 06 Dec 2026 23:32:38 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm402947835e9.14.2026.12.06.23.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:32:37 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/3] commands: barebox-update: don't pass NULL to xasprintf()
Date: Mon,  7 Dec 2026 10:32:28 +0300
Message-ID: <20261207073228.262515-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207073228.262515-1-eagle.alexander923@gmail.com>
References: <20261207073228.262515-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_233240_402763_D32FE9C4 
X-CRM114-Status: GOOD (  11.00  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  do_barebox_update() builds the default image path from the
    net.fetchdir, global.user and global.hostname globalvars without checking
    them for NULL. globalvar_get() returns NULL both when CONFIG_GLOBALVAR is
    disabled and when a globalvar was never registered, so a build with CONFIG_CMD_BAREBOX_UPDATE=y
    and CONFIG_NET=n dies with 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42e listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42e:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 9D1FA201AEF
X-Rspamd-Server: mx1
X-Stat-Signature: ujw9ngstrknu513aachdoyxj49bf53di

do_barebox_update() builds the default image path from the
net.fetchdir, global.user and global.hostname globalvars without
checking them for NULL.

globalvar_get() returns NULL both when CONFIG_GLOBALVAR is disabled and
when a globalvar was never registered, so a build with
CONFIG_CMD_BAREBOX_UPDATE=y and CONFIG_NET=n dies with

  commands/barebox-update.c:88:38: error: '%s' directive argument is
  null [-Werror=format-overflow=]

Fetch the directory into a local, refuse to continue when it is unset
(the network stack is what sets it) and pass empty strings for the
optional user and hostname, the same way common/devboot.c does.

Fixes: 4f328e47e5c6 ("net: make default netboot artifact directory configurable")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 commands/barebox-update.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/commands/barebox-update.c b/commands/barebox-update.c
index 3d967b729c..5e313da982 100644
--- a/commands/barebox-update.c
+++ b/commands/barebox-update.c
@@ -85,8 +85,16 @@ static int do_barebox_update(int argc, char *argv[])
 	if (argc - optind > 0) {
 		data.imagefile = argv[optind];
 	} else if (!repair) {
-		pathbuf = xasprintf("%s/%s-barebox-%s", globalvar_get("net.fetchdir"),
-				    globalvar_get("user"), globalvar_get("hostname"));
+		const char *fetchdir = globalvar_get("net.fetchdir");
+
+		if (!fetchdir || !*fetchdir) {
+			pr_err("global.net.fetchdir is not set\n");
+			return COMMAND_ERROR_USAGE;
+		}
+
+		pathbuf = xasprintf("%s/%s-barebox-%s", fetchdir,
+				    globalvar_get("user") ?: "",
+				    globalvar_get("hostname") ?: "");
 		data.imagefile = pathbuf;
 	}
 
-- 
2.54.0



