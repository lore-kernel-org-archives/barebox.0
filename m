Delivery-date: Wed, 09 Dec 2026 15:49:00 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbIyZ-000CHq-3C
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 15:49:00 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 122E02004F6
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 15:48:59 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=sHqfbG7r;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i24hakON;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796827739;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=H0hzG2zHe0umg+uBkDgqJeAIqASUC0P5UXmOSHdNWp4=;
	b=Ircrv/M274KR7LkEQXvDcbYkrbu2Vd7ejrP4bLxFh9+F4EajBD6aVqX4pLysAC0UXT94Lg
	dPsdmiuVy6/WxHuRSgwSOA0QS/jX26wHeYmGi1bDVEKzFfhj/4eswLBost45K76gYbA0Gr
	oldfM7QxocUmPPD/WHaCyIMNGDGX1HwMSNUzX9X1BiuNDucVp1hOmvAziBU3UYPYi5xbcw
	jW8N0EWtrk91X48Z5lu6tfb1T0K8DlweHBij0AjF/HrLGUGDiO2ApLaBycUPSOIunxGAE8
	XV0mDX0Qk001BbhNdK+1VMsD57kH5MAlnoC/TZw621vQXLKiWO04K0iZ9U9IVA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=sHqfbG7r;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i24hakON;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796827739; a=rsa-sha256;
	cv=none;
	b=ELvJdGjpwYteCyTtYZ6ZFVAy7uaN8y292B7HhL5OfAG3OCseaE3h/HtBvbCaY4RTcELSvA
	ehODflMUz369yyCb0QlGmVfOuZsUw1v6FDRb4SfnFwd2YACoeLFxyVTwMQTxfFjDr8XML0
	BJX47vkiB5uOkbyDWShQx53iIJdC+BJisP/pXSSC80fMvR/wqgZCOREG7zFAf4FhcoIn7Y
	80/7l30R1dd2GPsVvpWHxeZxj96w1coepVfgui19Vw/VklgUf9BSeSS+Vbs755zDrRSY6z
	HTrYNOSowOeGg3YOw0W0stS6LV13saZs3tPwdtwaH8cJYuurbUMMvvWgmSpmLw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H0hzG2zHe0umg+uBkDgqJeAIqASUC0P5UXmOSHdNWp4=; b=sHqfbG7rybcz/1
	wqtcgiRichZJLx5RHhelxG8E3+jRr4S/n0WepD+XJLuQDUvT7zuLbWKCyvGNYhaeeu7DFkkkJo/40
	ZKHHnm6YVUmPHaAh8EPJ8z8c53smj+igipP674d2+rJY4fQF8u3NfuoA6ztfx/ZtFMriW76ThF3B0
	T2FDCl8SiBBV4SF077BY0oI4wAGBUMdKd6+vzJFumzeK/UX8WoCi67Irhf6Lc73/AnFgVP80c+l2G
	VkOHZMykToODxKjf72h3MW9HP+fcDGmm4y8pSCImFiUpIZsdvfVbGAktJ5752hoY9FNpMnGXNVccf
	1xB4YlKQEpsuKIgF+wnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIpM-0000000CJFJ-2Ayw;
	Wed, 09 Dec 2026 14:39:28 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIpK-0000000CJDr-3kJG
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 14:39:28 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso7189501fa.3
        for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 06:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827165; x=1797431965; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0hzG2zHe0umg+uBkDgqJeAIqASUC0P5UXmOSHdNWp4=;
        b=i24hakONn+O2srjfKI7su/8bM87R4mK0FNGEIDOQkJ+Yp0p3xxm8peIbPcVLcjmGFQ
         TNceaMndOnFlGnGYByAXx4q4XzAFU5X3Fi1IDhpbZjrGPCxjfNBzkWRZTJyPlT8g5BUL
         mt5To+13IZUKuxp3M/wMj4lpZleuun+YsidmYPwwF3hBLA5AmhsjAwKmnzncl8xotaWu
         YZWbuAjq3IGXN/UDy2z1IH0Uxtbx3ku/BPWUUlM3zPmRbWUquzYVnoN56s/2Qy6x3tzO
         Zh+jS7DsKkaTvj9aciKqWoFVcBnURKvVC9QwCzGujiRZueMBTqdbSCJgtEPKHVAsg+Ea
         wFPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827165; x=1797431965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0hzG2zHe0umg+uBkDgqJeAIqASUC0P5UXmOSHdNWp4=;
        b=Ct7xZR6MBp4qQYZXErk1CkAlKu1WWQJDKFb1WuQ/AKywVjrYB1DQ0SIaPav3R0TWCd
         Jf9tNxN/MwMCThzDm/N1oQ0E3AtDZ4UxMz5jRnbir/P5nyNXxh9Ei6whxhj5LR24P4aM
         ra3VaHtKHhOcJOrGyWeHKPOJ0pyC7GLGA7lo0BfAOGykG8Q2BTMTV1pGyJzgMPhn3SLR
         V8bfZOI/SYvyg+r1kY219/00Cd31LEtVDIVPqTUgAJ3XXAnJc+20ab3DYMC73XghyYzO
         UydllybfsJEkw38C0C77PpHMFjOjkGh/UWZlK4h81AazojA02l45ElFERY3f+AoviG5s
         wE4Q==
X-Gm-Message-State: AB4q+uHGfR0nxz3ZBCMumzSX5NMMAZMTv1bLQEzCe0p/G9JO/DqSuMgg
	uAclU3UbGSEFFNK/JJ1YYeYgjB9fayEXmabGAHHcq9S65Xf/N6DRK4jnOVHuPo7j
X-Gm-Gg: AZFdTZdqUdf3zBLfLad/YqTACWOk+1yjMIhkx5qRLJ9jrG80eMCRuC6Et3DhpdffFLv
	/xR54vO4YyrxKZk8yAzoRxF7u/KUqwHyGyN2Pp+tN6aB6MbSkGB6miSmbe3F6ndIaLkjSEw8FdR
	tKgWOLTLOeH8YUCM2A9dZs9GjeGcDBAn1D/Ng3gtIU7qSwmhxP/3fbVr+xivy4jahowQ1JlvNCS
	f/CpNJbNyPfEOiQWbdPG83lnceJ7HKH+nCsBqskeitooQfAYl+pDIajSds/klIKOlht86MSTtxw
	ADz3HCJw9ExG9V47gQ1nQhe+XkCkJAyQJbl1Gw/ejZXmC486XxZRHOqcohSaEt/s4eoCa3NsmuZ
	D29fwuTiI1KKMWWd8inB7H3SpLr+F4dwk0QE2t1PjeftwkMIwe97B8nGUpuy6kHTMWSqPxkkWzQ
	vUHyuHnISOX0YgXd/+8ZtoWt1Ln1aXoFr8p2Ax8hSd9le+o3wrGYa4IhVzuTpKS8SrqNruuu7z9
	M3PsY9o7D4l2GlPqPH08s1cA38Up3BL12fEgCP48nADf7gNZiYdVrPQdiwkm3qug04nemmgVHY9
	hQU9x49O5obqyP8CQ9+QGU1sDKqpkx1ioA==
X-Received: by 2002:a05:651c:f01:b0:3ac:e24f:aa11 with SMTP id 38308e7fff4ca-3b04477295bmr6079231fa.7.1796827164285;
        Wed, 09 Dec 2026 06:39:24 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9d1sm4773431fa.13.2026.12.09.06.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:39:23 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/3] mux: fix parameter registration and the idle field type
Date: Wed,  9 Dec 2026 17:39:07 +0300
Message-ID: <20261209143908.2627395-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209143908.2627395-1-eagle.alexander923@gmail.com>
References: <20261209143908.2627395-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_063926_948903_604F8339 
X-CRM114-Status: GOOD (  13.74  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  mux_chip_register() declares a local "dev" before the parameter
    loop and assigns it for the single-controller case, but the loop declares
    another "dev" which shadows it. The outer variable is never re [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22c listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 122E02004F6
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22c:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: mf7jbp6t8qi59dinp8gm4d6wiq8wr7kd

mux_chip_register() declares a local "dev" before the parameter loop and
assigns it for the single-controller case, but the loop declares another
"dev" which shadows it. The outer variable is never read afterwards, so
the assignment is dead code and the shadowing is confusing. Drop the
outer variable and let the loop own the device pointer.

While here, change "idle" in struct mux_control from int to unsigned int.
The field only holds true or false and is passed to
dev_add_param_bool_ro(), which expects a uint32_t pointer; the int
pointer produced a -Wpointer-sign warning.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/mux/core.c         | 5 -----
 include/linux/mux/driver.h | 2 +-
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/mux/core.c b/drivers/mux/core.c
index 11f2420f89..baddce4ccc 100644
--- a/drivers/mux/core.c
+++ b/drivers/mux/core.c
@@ -157,11 +157,6 @@ int mux_chip_register(struct mux_chip *mux_chip)
 	}
 
 	if (IS_ENABLED(CONFIG_PARAMETER)) {
-		struct device *dev = NULL;
-
-		if (mux_chip->controllers == 1)
-			dev = &mux_chip->dev;
-
 		for (i = 0; i < mux_chip->controllers; ++i) {
 			struct mux_control *mux = &mux_chip->mux[i];
 			struct device *dev;
diff --git a/include/linux/mux/driver.h b/include/linux/mux/driver.h
index c37a53f86f..53f969526b 100644
--- a/include/linux/mux/driver.h
+++ b/include/linux/mux/driver.h
@@ -50,7 +50,7 @@ struct mux_control {
 	unsigned int states;
 	int idle_state;
 
-	int idle;
+	unsigned int idle;
 
 	ktime_t last_change;
 };
-- 
2.54.0



