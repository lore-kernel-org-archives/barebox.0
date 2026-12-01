Delivery-date: Tue, 01 Dec 2026 12:43:15 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYMGR-005CZE-1q
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 12:43:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 01947200883
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 12:43:11 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dwZUzFaI;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OvTeLQgS;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125391;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Gl2IBnar+yAwXCQxcBdg6EGtBIAytxZBIy7L5PK0Ol8=;
	b=Iircfei9kTt7e2BV13syAbssV+s7Kx1eDKfQ9hzh0LGtnclKb1f3kEVdaH4zL3f+e4Cocg
	edg8Clz/5yZa3arsKOyibrt99ZbPBhpS2Q64tIIyVgrtyUHxaeOmuSygSVqF5ohIlaxCss
	kKNICrx4DzECX5vKCES1yjhCJs+MbpCGQrP7NFMI8HJl0bJ0AUci87YJst+Dblf6PMrqWR
	FADR3C8WRcQjnk9k9Ks2Z7Pznxbmb6u3SzuMtNLZa+HESFglRluo36AarcNrX5EpA2EpeZ
	WUixmQ3AAafoZySvhFR7w8U+TVsf2TpySspdik7HclC3KUlvHs4OoS5+7joMDA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dwZUzFaI;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OvTeLQgS;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796125391; a=rsa-sha256;
	cv=none;
	b=cq9G3tVwT2O+P7LTWIoTQJ8DgEo56Blmw5/nSsgFasJQ4mdFm+e8dyNLk04JV1U91szmft
	nBjPl2ldY1AuLaZIdyjMumXbbkpFv9PdmzYESW4s6ZmvLAdT3LwvmilxTMCZASdkHCoXDO
	AYUtM0y8lk+0GxEvgWlmBLKHh7sRWdXAEM1+u9QWdueVldYE6yR4rMPMane+rR3JTHTxwr
	23chO0AINdsitKe360RXHb66Qtl8KswPl1F1NhxFAEUPiZzJJATCr177BaTS6vUwq5I1JP
	BUyCbPf6JV1KskgSV2mM2lIvQKVcDbXiqbW7AQ2fGdd3fS6Pt9jVoBF69lcQVw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Gl2IBnar+yAwXCQxcBdg6EGtBIAytxZBIy7L5PK0Ol8=; b=dwZUzFaI26C7BgEaxgJcogOdpx
	RsQJFCqKd3A/m2zQ3vNDTP8l2s+DOqD7vkwehCwbjGg/sHfdGMWvvQO6/tcgN6VGlZdJ5TAR3ZLGQ
	C6GGDVUFA8mrUoVc5NX3KCHpjjFJTHQcyfatQgVeYG+9AueSYP2qDI+mCM83aE7cQHISUAOlCMxTC
	7G6/qti5pF5yWM2xCBn4casDUxZyPnBvHWh2sHIrRvh153ITV+3Q5sJ0iT0aMg0B1n9QQIjqVB+b6
	jZ4GTPfdH25yCt/754ExmdJNkvR+jy8r/x/C21jTgqinutb6yq40LKkh441+6secOSqeR26A//h7n
	szl3Ea3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMFG-00000007dhR-3X0V;
	Tue, 01 Dec 2026 11:42:02 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMFE-00000007dgb-1137
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 11:42:01 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so7962459a12.0
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 03:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125318; x=1796730118; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gl2IBnar+yAwXCQxcBdg6EGtBIAytxZBIy7L5PK0Ol8=;
        b=OvTeLQgSAggxkRX4rb8zU15ZftA8SfnpH7u3RYayhy5i++srY48trRhXOhMGxHuN0K
         DkW/v/ETJ1Rl22eKuvd23yJ9Qw+Bq5svYZGBQ0IZE0RQsMeDHe7s+cyQ+K6D8loOXy3M
         Y+Yq1GGp/p9IBKtgqAJ6iu5yOt4rKZP2XAzCVKyy6IkN3ib39ipzxXCvdmGLVvkVi+Fs
         QbVWywhzLT9Tol+D5ln8oL5NI19HQzE1Px9r0Z4ROna1ZXrTw1y2WXWezeoxRlSJt7ca
         J8bpp3uVAxqqcljKACHf3/21XOsHug9jdO0MIZjVoIVWFgqfubKVv2EOgecnVAFtrw94
         hOSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125318; x=1796730118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gl2IBnar+yAwXCQxcBdg6EGtBIAytxZBIy7L5PK0Ol8=;
        b=bsc7yx18yIvFGmfJejWG0nfcn+BhbbPkKlR4u6TLWLmgT0p25jAD2KkWs4XH0llyOV
         a2KBcI+9FAZCq0kirDKQzxHVKQEFpKeokto5VYfym5JZWwXWr2Z/lDzYMHyMP+hwG55o
         DLj4GmUrSzvlSzxVnLeuuwGLK9AwbznUe33VddFEnFzn1d81KU9qIfzKOz0jAULt1wfO
         T1GnHOBQ1HEc4YqoatspdolcQKO8KJlZ3YpPD7UvfWTk20g0QCIOOtkM82sC7eqfixKl
         PDFuAdDnXgh2LbdPv+ojGyw0UnCnK90lwxuCmJrNukoItJlMOOdo2S7WjY1nlbs+Hecm
         Ea5w==
X-Gm-Message-State: APuU4Z/pQd2Qh0b1SboP5QjpSN6/9HomOo+yuERF7w1svhz7n7QZJ2OC
	diV34OmvxnGejqQnAA4uludTsu8VKfV2gSYisajHwkbTRESOaZKdW49blIKKi8tY
X-Gm-Gg: AZFdTZe7qJOX9l4X5sJZPkVftTzVNsssEZX4Az1Ux+LlSkD8BLu0r/+Kf2Sb4pxehNh
	qAxWWwh/x5JtVLHDZNF1cO3YBeq+gGlDkMZAYi3v75538infAVaqoK/IJP9JKb9eDbiPyx82Wy1
	78JtN0W3ReguKEMLnjsjWBqP4B7uJ4FzxQw7rI0ONb2SbDBw0fcXJhHTkULQW7dpNmMMb5W52Jv
	UgL3IkJ9dv2ILOo3Y5VwqtmlyYap+nw50deqse5avzk+ZiBBh8oZZuiC8JR4AaTBYRBPI8YdiE+
	Ldaiem1JHtPRSQeZOQQFwYFuo7Q+enPaAs++QoZcrPdPPV78/qajOBBk/+qc1ghnE5VR1KdPyDT
	9xMtK0SLMM6s6wx9vWCccRMTLYesoYxUfgGck3r73gsSISK2AKayUx8yUypBIC929+BFzHHz0gs
	b7LCCSbUwDu8CAwIpR8Jh+ClVeP/cpitINqLycNyNJXMGUOSWtQ8olcuDRJCfuR/+VME6+fqyNF
	XB74Zgv+kBAFVVoM8mj68goXnWsJT9MiKh+db2/0ZMBNIb0T2JLBoy/58dUA57aHrsWUndmAAoA
	IAEfSoJAxz8ACu1UAnNV8UzIPVm7AzJrGw==
X-Received: by 2002:a17:907:f488:b0:c4d:28c7:eb21 with SMTP id a640c23a62f3a-c513a8845b9mr2805888266b.29.1796125318376;
        Tue, 01 Dec 2026 03:41:58 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1240073266b.45.2026.12.01.03.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:41:57 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] usb: host: ohci: restrict the driver to 32-bit builds
Date: Tue,  1 Dec 2026 14:41:54 +0300
Message-ID: <20261201114154.983992-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_034200_287704_61D9D0C8 
X-CRM114-Status: GOOD (  11.36  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The OHCI driver stores physical addresses in the host controller's
    32-bit ED/TD link fields and converts them back with casts like ((struct
   ed *)m32_swap((unsigned long)ed_p))->hwNextED Adding a 64BIT (i.e. x86_64)
    randconfig makes USB_OHCI selectable and the build then fails with 18 int-to-pointer-cast
    / pointer-to-int-cast errors: 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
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
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:52e listed in]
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
X-Stat-Signature: 5bmy366qoyjo9o3zs4tsh9jykktx6duq
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::52e:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 01947200883

The OHCI driver stores physical addresses in the host controller's 32-bit
ED/TD link fields and converts them back with casts like

	((struct ed *)m32_swap((unsigned long)ed_p))->hwNextED

Adding a 64BIT (i.e. x86_64) randconfig makes USB_OHCI selectable and the
build then fails with 18 int-to-pointer-cast / pointer-to-int-cast errors:

  drivers/usb/host/ohci-hcd.c:608:46: error: cast to pointer from integer
  of different size [-Werror=int-to-pointer-cast]

The driver has always been 32-bit only in practice: it depends on !MMU and
every board using it (dss11, at91) is a 32-bit ARM target. Fixing the casts
properly means teaching the ED/TD handling about 64-bit physical addresses,
which the hardware spec cannot express without the HCCA/ED layout changes
Linux does through hc32_to_cpup()/cpu_to_hc32().

Until such a port exists, make the 32-bit requirement explicit in Kconfig
so that randconfig cannot enable an unbuildable configuration.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/usb/host/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/Kconfig b/drivers/usb/host/Kconfig
index 186c17fecc..b879ed0f2c 100644
--- a/drivers/usb/host/Kconfig
+++ b/drivers/usb/host/Kconfig
@@ -34,7 +34,7 @@ config USB_EFI_IO_PROTOCOL
 
 config USB_OHCI
 	bool "OHCI driver"
-	depends on !MMU && HAS_DMA
+	depends on !MMU && HAS_DMA && !64BIT
 
 config USB_OHCI_AT91
 	depends on ARCH_AT91
-- 
2.54.0



