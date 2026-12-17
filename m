Delivery-date: Thu, 17 Dec 2026 15:06:13 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeC7Z-002v8J-1e
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 15:06:13 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DECD92022B4
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 15:06:08 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ccDo5WM1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CTk1NY9Y;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797516369; a=rsa-sha256;
	cv=none;
	b=S4G/eBOddkIan/We3OFZRhLhvs++D/2ZvQDTKeTSgixRw9pvKraxLpM9t+YP05A1FOGPJt
	m49sRLsWaO4wiN9jBciwy+90a4h+wUh66qqz1hEBJyiV3Oy6or+emo0xQOI6NleI/uQFia
	6tmIkuTQE0JTHicTaxeeJr/tPH8WRpUqWYH9c7ND5cGdP6kGZT47vvudwjpyB5kGE+Gi24
	P7Ouxh4CgtRzDNbhL9FMx2u6Udi1qrqOTve72SO0UT/ptSbORkZn0GN6r5vnaVgEubqVcN
	X95P7ivvb6m0eyCDewLq6zVeaDGRZ24QwjycjwGhXs+Nc1TWbz0I713OSmZIGg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ccDo5WM1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CTk1NY9Y;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797516369;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=wW9ee+ukORfWfNsHxrvSwEzlAqVh1lNYZIblqLzWkbQ=;
	b=LzDsSvzZD/IQsG+NqdkiYOIBFp9AZHBEz6YEUX+cUlqNPe/XG92sziAE2+ZH6ZsfisrM6l
	S7TgQn34so0SBlnjLb2yQYn1pECgwtFBOGp39FxE8hZn9+mC701oFR2qTwQScbNtebjX3t
	vturJr433SCpr7aoCMVGHtoByUyxDcQJqYqmGmNxCI8J6pIzWwkgfKggWTXlDIw8+UwLwQ
	fPkLAKTSJRvULyUSHH31wduzwlMt6eMwHr5D9NUGPrJD3KM/oZ+F4Wfzz0MvMiDBNFjHai
	H0dhO4eUJ7OYlKY6ehfmNtIjjgFTyevhmBJq9vrSitQYSrgzI9fqKRNhN5vt1A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wW9ee+ukORfWfNsHxrvSwEzlAqVh1lNYZIblqLzWkbQ=; b=ccDo5WM1TgRTjyVZgbUPvM91rw
	AUMrQklBLmRwB5di4HsCVaNjlriYHbT01v8ldclSB+gCwQwJ76u0csI37MTRELjTQ/CWEHgoCKqnE
	f03jhfP0SznXo/WQpauapB50EVCznpdCUpty3oKZAodiDEh8IhJtf3su34h10VqJyZEjx1b7jvOzk
	eeEKAHNpBCN98k3OAKbTMOemGPdd76GhYuRtoJK/AVF3GcS7oN5K94xPjrIWKAru7YUOp9w70yVAF
	vdc/WFGBDdr1tLZUoYcjLbFnAEsJjjKKoo2yIt/DGqw2KwDAggfGNYiNQ771UTX6/HkJZ7b87MK6S
	A41Q548Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC6C-0000000Gz0I-3IkG;
	Thu, 17 Dec 2026 14:04:48 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC68-0000000Gyym-01bD
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 14:04:46 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so796435f8f.0
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 06:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516282; x=1798121082; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wW9ee+ukORfWfNsHxrvSwEzlAqVh1lNYZIblqLzWkbQ=;
        b=CTk1NY9YxiEyBD3rm8C7KLiin7V7HAdj/pcVenJm3P3qk+WW1QFRTjrXaazgD2C3kD
         PeyDceHORUPNDxcy80HQMXpy2uYAUQKAVekvMconKjwSCwFTusJoEHWxENJB+uPTDnpZ
         iefel2Pb4PYkimPzHSVFox3HmTduMh0gTz9xxTpoQb/xW8h6HRUt6lHbDxNS/pFDBATK
         aDahRSs/YyCBh5iMPjipVW05hwPggtaKwoNjQjF/YnhLBluNZ1iypj1C4Cw5IqI0zphd
         wMAIOudd0CBZmpwLw+IrnEawpj/P6I2AevZ8hp3rgnHab/zgSkHt4wtcoPfLc0Aaj+Q0
         MDlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516282; x=1798121082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wW9ee+ukORfWfNsHxrvSwEzlAqVh1lNYZIblqLzWkbQ=;
        b=2i/k8A6l3XqmhpL79nShlNozk8GhNIDT5gQcw94TxMDZwfGj53DKDxUnTyXJBN89KZ
         2Qph5wW5bHpt1YRih1fIADCO2mxnZoZpTK5EaXFu1AmbWfjX6hKCp7Rb5sSdKfPr06gY
         WVYEbvrb7EatNvE8Hg183nHssrZRG/L8Tu4Uuk8KJoqHuO00xDgdctn15LPGDivP/Xyv
         KvIp6ySPi+H5TaFYNdGwtLciU6+9XNqJXUiQe1ObGQwi7GkYQSSv81xtlTUQ5hS9YAqW
         TtUydjh83O7get3GrUjM5I/P9vykQ4eMFyV8J/3Al8PqEAm8LCs3nBzJr/hJoucdm3OZ
         0EJg==
X-Gm-Message-State: AB4q+uHNJyxt1LaSODaggzRQv/J0QhTNjEQtv0s7XfuUNzIe4RxPFOPQ
	jm2ZZdUFwqELslzpp1pN8r9ZaXaQxOj6aMVGD2HnwxzgV0uRFFm4V0+NqdXYvPMGfDQ=
X-Gm-Gg: AZFdTZdt12QvXdtXFfmuBxI0So9SThXG9xjJDY0kYMaTcfMfDaBbixRVg3jD0bCKB7x
	aNopTKDfwWqDIP643FO21xgRbeuMXguE5yddnBkXDJTmIgtaKXIf3JDGs/c/jvE5FT62TNtvr/b
	EQLWFdSis6na14DYKLVkZjf6Jru+8+pZ0R6oSOOrPOYHXYEqjnd4SGlSr8hUbeNTja8AK9SkEV8
	C0b3uCHlCUeDg6U1W94+eR0Mbnje1L1gZtgJnz1KM7cKrCPIu3egEWgazMejxTevqAEDf2ON+m6
	jusl4P19O1dj0J0sSY8iS1IzUAY5bc4CuQkRcWTamyrp+IlJm5pxwe+ACZlfCyDz4a8usNJ9rl7
	bD83GrjmJmKb+DXykoSYjakl9PxKw7B+YweTsOnNr2nsnnAQEpCN1ezMZbIgDDv/5MOQPKOd0UI
	dkJAvqpLo2aMRIr4BLI6kI6yg80c+VHeVgcOURQqp6FCTMozE4dtf9q8pV9KGOiOAjuY+q/XRwm
	v7dsiZLBV1eYs9xXR0Rju4INWBxTwYHVfK60nVB/UpEOHt/Q4KR4l4bxWrJ3tzuUB7hwulFBbTG
	iBD5ykfKf+5qINXAyrwC401OqzLB2nJ0Sm3GZfim67urip2BHBVoRYNJuKrSXtMw7yEQ6GdjvOw
	nMIoB7ASt9esZ9SM=
X-Received: by 2002:a05:6000:61e:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4eb8153851emr7818210f8f.1.1797516281828;
        Thu, 17 Dec 2026 06:04:41 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm1826034f8f.50.2026.12.17.06.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:04:41 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] commands: bfetch: report USB based on the host list, not CONFIG_SDL
Date: Thu, 17 Dec 2026 17:04:28 +0300
Message-ID: <20261217140428.2688430-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_060444_045582_ED40DFC8 
X-CRM114-Status: GOOD (  11.49  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The feature list of bfetch prints "USB" when CONFIG_SDL is
    enabled. That is a copy-paste leftover: CONFIG_SDL only says that the sandbox
    is built against SDL 2.0, which has nothing to do with USB. The [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:434 listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: DECD92022B4
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::434:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 7mhze67tzf1dfin7eixi1sihmdcbhk6h

The feature list of bfetch prints "USB" when CONFIG_SDL is enabled. That
is a copy-paste leftover: CONFIG_SDL only says that the sandbox is built
against SDL 2.0, which has nothing to do with USB. The result is that a
sandbox build claims USB support and every real target hides it, even
though the same function prints "SDL" correctly a few lines below.

Check CONFIG_USB_HOST and the host list instead, matching how the other
entries report an actually probed device.

Fixes: 99285b2c3dfb ("commands: introduce bfetch command")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 commands/bfetch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/commands/bfetch.c b/commands/bfetch.c
index 3e0ee9c170..e28aa0a5ba 100644
--- a/commands/bfetch.c
+++ b/commands/bfetch.c
@@ -402,7 +402,7 @@ static void print_features(unsigned *line)
 		string_list_add(&sl, "RTC");
 	if (IS_ENABLED(CONFIG_SOUND) && sound_card_get_default())
 		string_list_add(&sl, "SOUND");
-	if (IS_ENABLED(CONFIG_SDL))
+	if (IS_ENABLED(CONFIG_USB_HOST) && !list_empty(&usb_host_list))
 		string_list_add(&sl, "USB");
 	if (bus_has_devices("virtio"))
 		string_list_add(&sl, "VIRTIO");
-- 
2.56.1



