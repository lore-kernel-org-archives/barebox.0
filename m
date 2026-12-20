Delivery-date: Sun, 20 Dec 2026 20:33:50 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfG-00407R-0l
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:50 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id AE7C2205CF5
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:49 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BKldQuiN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iZQ4fbSj;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795230; a=rsa-sha256;
	cv=none;
	b=N56XpCOkI99jmHWPXDcwFWYQvGIgS5hl4Tx0+94AUAAoj1lkqCjqVA9QpCEmjm7igR0LC3
	sYui8y6uRTiurcJu2I02rE432JiZv2Uwi6iITlWBczkU/6lbPg8CdfrQkaH2rUCD/hM9AL
	3L22ii427tlFIWRzQPvYHUkhbybj/PQtLylxGVH7V/Z4zDGbaF1Np0ZaGo/E7skzkNPrTU
	AbVWVYMxYYMA36u5OInL+UNfjGUaDEpydNqhsrV5sKlyC+PKmSzAHLHRJZEoU45WSWdomE
	/aIkncsVYMCWtEywftMcwWV9ocBvPueYwsFymSqt4mpM8Jed6N+aRbQphTy3pw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=BKldQuiN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iZQ4fbSj;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795230;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=7USyvp7MB9XnpsB3CKLfLNt3/xeS1fB9qmalFjSCxc4=;
	b=Yjn8Jm4ouBfGuhRsIOesl1njhv071ozOHtZ/KJwunP9nliTScaAKQIqNk51kM5mUlWYb3p
	bcXlhKYBJX9IlFJkfjnL/zC3YJZqxnCEBYQgB60axPKzXQlAYQlMqOwQ2o+gOlzf2qZI79
	2NoMkV0YJt9XFy6VWFbiPc196MHPcBAL5zJRPUFfkt23rhKdaNwn7qFUoufUm9sgvG3xxj
	rkz0Zdkbsip64tKuzOt4eaBsY97fCjBF4+Y4o08Tu0LvLVB2M0gbOJiTsMzopDaAnAeoHg
	zgmFOJtTlf2IDK3y8PvRv/quTfzqU8S4BMy6biAqUovsjJc6pZx2+VqXWTDkwg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7USyvp7MB9XnpsB3CKLfLNt3/xeS1fB9qmalFjSCxc4=; b=BKldQuiNLkU7bV
	cbYrWTgRc0rU6+fNbGqXR98rdhIrf8Wv8yCF5nW/Hdkw4AQPaorTYPl5+y0LXhMkoqzcg0yX+7QRq
	CTxkZm8CmWpl83DDfTGkrnz5UQ7nXvmPJA9KAogSUG9qyK0Y+bXoCJetN5s7sLZx6iOUBPUnpxtoV
	4gLFhJo+fx6CdSMo6EYlsEaKnI9SPaenPg1R5H9zlboZxduA2Me7T4NxEYYkSBOzFUz0dfz39WPeC
	r122MOoz/Sz8qiEwNiQtFPaay0zZg3sD5KUrO1c7V+uxelz9RU0Y0hTeIDtWnvoTGE7n2XcO2+CFd
	3OD2urLoooLpvqWlCjIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeM-00000006jDf-3uIb;
	Sun, 20 Dec 2026 19:32:54 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeJ-00000006jAg-47vT
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:53 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso378229f8f.3
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795170; x=1798399970; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7USyvp7MB9XnpsB3CKLfLNt3/xeS1fB9qmalFjSCxc4=;
        b=iZQ4fbSjYPMnXkK0+viVMSYBygeaIHyXJIVPDVBmcLpUO/OwJZ6zRAvkBBa789Mg6F
         2gWIn5HcxcwUS7cRMWwAA+zj3RPLnxBfJd6rG7rg4IPTI+ZluXB9GwzrdleMojeLuFhT
         WajAOlFzhORL41TTYIVm2NDfYQV6JSlMFe2L7CvzEfMICAci4rKb2gAKOLMs/vsjdBZj
         CI6XC+AOBkJn8fPWrRxbAUtaxr+e9h0ZLZej9WkySVmbgU/6SrhP+i7keWrF3v/PDeqt
         ZWYFARHi6jifhwesz7orNhnR5o0I8qPGsT/3W77F/kWeXUAIJoUCR+BBucRkr1hhOgqP
         TV4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795170; x=1798399970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7USyvp7MB9XnpsB3CKLfLNt3/xeS1fB9qmalFjSCxc4=;
        b=rV98doLkFgK6Cu5AbVJ7vyqWj3qH0vSgUtJvAdzmC0+iZ7dBwtA2A3T6Wly8a+kI6N
         s95gVqULxS6X2jxeL5wtSQAT/xNSBOIty6eId5cbx/l+mqUSgvkliksmwLPMl+5fWUBf
         NxJPJBKUbJZ/LvyJmd/gMXhritFd++UQ/tGJmdRaARJREpMCDi+Bn5wm5pWwpWXnSXtS
         lrao/DHTcTMg1+oEfctWJ9+zwAZvvEWBaL0j88xDr0y0txeL8ENDmor0MgIMmfgndnmU
         01zM5bNXshfhsW2+qug9pwOeyZt3Svwe/Oiv0ITtrYKhvVTKE906/Yx0T9klXQ70jzJF
         ++VQ==
X-Gm-Message-State: AB4q+uGnzjm/R5XC88EOS+f7V9arfcRnVCKSVnHsGLsdeyYBevBPxBWH
	zwaKW4UnWHPm5zEhle9LI3FN9BnhyzJXUMhNHpp5FhwSckMY1oTX9roilFcgH0dh
X-Gm-Gg: AZFdTZfrLbfbQ2cPy8m3PPwYydCfWAJB6UwOUK8xhBEPrp5UwTEud55Z5YhcZXlXzCo
	vtNvbqbqwPONGjjPzRsatZLODI/10XEXClIi2/I+/ZbGoDxn+IGA5XLbjOe3kOta2HlSBqQgd5S
	RapKY+FvquBBM2KlskCbQUqhpDyrdwX4j2rmB8m8I0ihNpqkD+uC9o2AdCJJ5kjEMkDF0U5jfEe
	hznKK6SW1zBsCX7OYn/x1xlxfiQC9iTSIumNgz27oPIV0mNDy3IAGn1730Tazn5W7l1CCXSihjD
	hGwleb2ZYSnUzS3PBFOVOuwXY4kAPX2S5KpFw5BmLyKHTahtnEiULqt39E2qJQj0cx0cvZqUTYI
	vsNLcJLo7TNYv0JL3kXbDSqZ6+QH/4uJNTVsc6Bw3dm1sISlnO3mfHB+J44H97a5PQNTJmEoYHD
	BTDYg+czWQsui2HXTH28qtXX9nfcbMO8qtP51cOV2daSVrPPFAvwpQgRgcpKMjAju7KQBRz6QLy
	c82Qf6UyYfyx90pAua66mCKRnmDbY9J69dvz5hPSpCee26DnnBZnb40/xR9G14QQ36tFFlL08aD
	40xohFRmhxVoLCA7zO6WEgyQ8yY3NSui9MTZd7kpizHKFT2hIcje9MtNXKpHO5YbLgT/U1lsqB+
	hEOfGVvMYhPi/0cY5nSmiMjc1XCBM5M26gw==
X-Received: by 2002:a05:6000:4381:b0:492:5ef7:5d98 with SMTP id ffacd0b85a97d-4eef630bb13mr8140990f8f.38.1797795170291;
        Sun, 20 Dec 2026 11:32:50 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:49 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 02/12] RISC-V: fix vendor name in SOC_STARFIVE help text
Date: Sun, 20 Dec 2026 22:32:32 +0300
Message-ID: <20261220193242.4121126-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113252_035207_B27B89FF 
X-CRM114-Status: UNSURE (   9.18  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The help text of SOC_STARFIVE was copied from SOC_SIFIVE and
    names the wrong vendor. StarFive is a separate company, so describe the symbol
    by its own name. Signed-off-by: Alexander Shiyan --- arch/riscv/Kconfig.socs
    | 2 +- 1 file changed, 1 insertion(+), 1 deletion(-) 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42f listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: AE7C2205CF5
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42f:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 1ompfmtuntsmi1xiaxx11jhy3x5cjdg3

The help text of SOC_STARFIVE was copied from SOC_SIFIVE and names the
wrong vendor. StarFive is a separate company, so describe the symbol by
its own name.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/Kconfig.socs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/Kconfig.socs b/arch/riscv/Kconfig.socs
index 0f9cc44392..41f2672205 100644
--- a/arch/riscv/Kconfig.socs
+++ b/arch/riscv/Kconfig.socs
@@ -77,7 +77,7 @@ config SOC_STARFIVE
 	select HAS_DEBUG_LL
 	select HAS_NMON
 	help
-	  This enables support for SiFive SoC platform hardware.
+	  This enables support for StarFive SoC platform hardware.
 
 if SOC_STARFIVE
 
-- 
2.56.1



