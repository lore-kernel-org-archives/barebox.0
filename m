Delivery-date: Tue, 01 Dec 2026 12:58:17 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYMUz-005Cje-27
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 12:58:17 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 18DFB200033
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 12:58:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1unYflc9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Mlhq2Pli;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126293;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=+afH2spnUBELcZMTeeDnHW9GAgtYfKztB6Vp/rxGAj4=;
	b=X7QOWy0wsCgAdXJil/wyTZCAutoMw3Dz+ILhRpxpGxooeX6KlJfMPL8UirzbVeuuEKFrtr
	/vHmTtYymHb43MYNXSkXHvYNDUCjFA18SyF86slCzFhawkeeWB2Z1kWRdbn0773d23teBi
	k7fghS7SCBWA07e09KCVFcmRU7i8znA185lFMTjhSNVdGIYlH3PzZAL9f9gghIUt0LfU3N
	uwYRd0Vy9bXpd6MIud6RJNCvY94FyghCEUElF7EsYI6WYqHLd+K86M5vU7AB629gHxD0+E
	7OOGdjENrTiNfp2eQ/g5LsTzQLl5Qu1KWhR1aFVIZpwDh0asMet70805+fn33w==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1unYflc9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Mlhq2Pli;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126293; a=rsa-sha256;
	cv=none;
	b=gpuM1bNORqGigtl6bNipnOrcevlM5/yRiwjHTB5hG0hJ+RndLbKJpxUp5wv+vqO+W2X7Nl
	lvkJli55sJ7cBaAEP8lZF39afvMJeSVX6elWl4pPpSwiWZStN9MhZkEj36c098V0ETecKI
	df9N8URPPmxSJb2u85Cd1Y/viK/9CHySpb6G4dG2F7dkfe1MTFwJIdJHSDK9jXfKtBM4JW
	SmSvN+E/FjzJRxJMSzVSHgEEwhMsPWmIHXa0jAlAZ9YQMpg/n6fc4DDG1Z7tDmx3ch7bBT
	bRAnh00PDd68oo9Vb7KAdNKSZ9nyJnvzGl+O1pG2STmnN0FV4Hx+AlJRmVGYZg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+afH2spnUBELcZMTeeDnHW9GAgtYfKztB6Vp/rxGAj4=; b=1unYflc9uxPYuXq2eBkt3BhvRv
	KxcUliq3dEjqxpIbD3cahyqGtBoK0p7TqTISaZf8U72YgsTZrMa2h2eujuUFQswPGEEv3rAEeNZ5z
	/6FLcTKCp7J9++9aTYgMpb1ZdmAVmDvnmeNyz26I0nEnD4pHDdDrIuAhQ0ItJW6UvT4BQ4d23O8Tq
	eJP7m4f0sZ7Z0TjRsbnRpxRa9yKoYq8y4U7F/UyI4BKM4iqB2rk7vPqcfPVO7V6+91oUN+jl3MMim
	Zzv44qys/+jov34kuiiGsMU6Y/UDWnu4YgJAccZMkrCJb9+B/+WpkWK+xv7RsI6FYGBBC2OMFdj+p
	g9WIEnJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMTF-00000007gJu-3JJQ;
	Tue, 01 Dec 2026 11:56:29 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMTB-00000007gHH-3bT7
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 11:56:27 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so7588806a12.1
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 03:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126184; x=1796730984; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+afH2spnUBELcZMTeeDnHW9GAgtYfKztB6Vp/rxGAj4=;
        b=Mlhq2Plia4ftziBb6fb97rGdM51/DaqVRkd5aCLoIwI5GGvySxIBObBwdipW4PrxdX
         Ls7PEYRgMcer1Us8b96yyId1CWB3T0qXIC3/WD63HrSdLgE6bfYBPm81MuilEaN6yvMf
         pVyeHQ7H96jn/P83Qo0HKeKN8ns61P+mAsmHxnk0NBZv++8mHwrCpX+xiTgIGQeh+Fr7
         3B76+KhisGYBh/aPkiERdFE/iSJlUypgT24bJC/5Nr7xQtE/2DYX6TK20mzuXM2a+pId
         5JI1b+MdLE+LOrBeYIPxDfFvBo3o9yR8sCNa7Rz3WuI77hitvrJrmxZVHCGzEYYNJK53
         XjsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126184; x=1796730984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+afH2spnUBELcZMTeeDnHW9GAgtYfKztB6Vp/rxGAj4=;
        b=tk6xzdz5A5+GM5Uz5yPOsc31D3jJH2H+0ZtiFV0BAM91Pa6WbQ7Ht5tUPhiJmc7vHX
         TGhpy8XJFQCXBDWWarIuHsz36f+VaodrROAcTVUROH9l3j07B5k8OK41kAruHL3S5jBc
         l/XxSbveM5NPDUiSyv7vbiZMt7ca9pxmnsT31a/lELhCI73xhdwBj2Jv8S0etULdiOu7
         NVN52ksG/+qFVaMOYqzTL0KKK9lR8vt4KKkeFA/Bn3fi3MVXQhePjIbQ9QRtPYlEjOAO
         OPp64vYz1lHTijEnL7yHq5VpYukmPzN2gZMVQTJ1HXWGtMF0yo3sFasNt/MZHLtlXr2z
         Y8LQ==
X-Gm-Message-State: APuU4Z+CdDskqiZjYQ7PD1Gd51nm6vcxq9DRDuQCr6mPcnYcsB5T7KE0
	vV/vNEa1vf0O3tCf1xIvsXXIWqExL+2JY0XZ6OlcLtI6+LEIofXgCjnCfayz5PvJ
X-Gm-Gg: AZFdTZcbFbdE5Vt1YarhoseqHIENiF4tha06R0jk8W4B5k0OYobbQPnU93AeC+Z7d2j
	JcSZr62UZsx4UPR10zcfwNOogjT0WrSAXmjGLvbxooQKlBdtUdiLbCePzGlEkBIT9i9Etat46Yu
	nHA8MYJi7NKQWocA7JJXlOXcrrFm3ftIM1FhZgroJXIOD+AW+IkMeBsvulhWB8FFQJIa9f0DTCf
	CfTnojELYU23RQo6MrzIKwE48J04AFu7Gdq6pvbGACmllu7E8zvwwbOwQkuYVmNJlGDtF9U7UD2
	iKkXph6hMP1Gcf2ONqyG1Obq1e0ej5xtsmNB+Ky4oKJX2pOztvmAa8o5vHNePYaaWWHGjy7QR4h
	zidO/g9hQlomsL8ZLgU65oHUnKnikpqU7mWUJvv6Jmr0eqqd5+vcVPkvMURq708288CtvHvPWdV
	48yZsyKGHsR/EAB34XnutsPrJi3gZpZK0JjQ52E0p9+k5ZTf+6jig7ztF5Im63CB+F7OW8TPn81
	eb2W5LtyKfmvWvCkKxJj03Il5CWwdWCSrZiQogt7tIXs47vBTwBpkTzPQ3WpQu3fqcePj6QtV8J
	9YTs9LtTOLWu7jDW9IxICvXG0WlIOqw5Mg==
X-Received: by 2002:aa7:d759:0:b0:6b5:74dd:37ec with SMTP id 4fb4d7f45d1cf-6ba37c7bcfemr20745589a12.1.1796126183606;
        Tue, 01 Dec 2026 03:56:23 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm15541459a12.28.2026.12.01.03.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:56:22 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] boards: Kconfig: BOARD_LXA needs OFDEVICE
Date: Tue,  1 Dec 2026 14:56:19 +0300
Message-ID: <20261201115619.985150-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035625_910707_1B69E221 
X-CRM114-Status: UNSURE (   8.21  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The LXA board support creates its devices from the device
   tree and its code is only built with CONFIG_OFDEVICE. Selecting it with COMPILE_TEST
    without OFDEVICE results in unmet dependencies for TLV, w [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:52d listed in]
                             [list.dnswl.org]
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
X-Stat-Signature: 5g9haax8gwj7ayeojghir8p9q3qydim3
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::52d:received];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 18DFB200033

The LXA board support creates its devices from the device tree and its
code is only built with CONFIG_OFDEVICE. Selecting it with COMPILE_TEST
without OFDEVICE results in unmet dependencies for TLV, which itself
requires the device tree support:

  warning: unmet direct dependencies detected for TLV
    Depends on: OFDEVICE

Make the dependency explicit.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 common/boards/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/boards/Kconfig b/common/boards/Kconfig
index 53bbf83e00..ceae954a9d 100644
--- a/common/boards/Kconfig
+++ b/common/boards/Kconfig
@@ -36,5 +36,6 @@ config BOARD_WOLFVISION
 
 config BOARD_LXA
 	bool "LXA common board support" if COMPILE_TEST
+	depends on OFDEVICE
 	select TLV
 	select TLV_BAREBOX
-- 
2.54.0



