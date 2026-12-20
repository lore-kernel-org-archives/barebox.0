Delivery-date: Sun, 20 Dec 2026 21:26:23 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfNU7-0040w3-1r
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 21:26:23 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CDE62201E7D
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 21:26:22 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Hzfjxycn;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lWSusnBz;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797798383; a=rsa-sha256;
	cv=none;
	b=OywyAvU4KoVFC/d5m8FxxVO7eaEfS5hNAzqlRzVzYYafoxEB/ejG6Ej4i4j9+LIs/Bon70
	0IW0nu7yMQjm80eRkeyNdNKwGQT3Mx/Gdb9CM6px58p3vbGgjNkfDPiOFB0ylkG6ZFT2YG
	CBFMHrzFzuM+/jkKKkfvpkSck/r9PaTd7eCdLPhgHiltp8bTx0pWH6niceqZAFhT/tqcFT
	n1Sk9Q6kU27/Q4jAh0WRyPKC6xVh91lq3R8oo9RSpJpTn5iYgL1AyVYS7e3wU530ZmSyNb
	a3CU6XhDbCa6z5AXcFdD9ZrFEiEI1eGMQj57nBgKVg3aOmFTlUKphBJwiIvWPQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Hzfjxycn;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lWSusnBz;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797798383;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=MDSOrMphcFM4JG7+EJJFg0BywoxLiADBxRMuUcK/MOA=;
	b=SwwFg8M2Anozybba6JbVFM57vH8k5Iklxp0qmNZsMEXyyXs1D3zO/dzNJD4mCCB6BK6VGc
	RjfA81aIcHu5CISKCn4Z89YGtd4wS3HJ+2Gm+ak0YoeWmL6i9uq+5jCosqs2XuP64jG2R7
	+cExbxJZdOs0KZsatyyCJ1FCGQnY4snxqaXiRq2TLSuzQJ4yws1Y6DEoUhb8xUkdsHnW2a
	E9C9UEmYDpIm6FE5hcXgGng/YeUU9rY0yI+kOYLUvLAEIRCbGdY+8nOzXVIMXgoGnPoV+f
	9T2TARm6pwsgMIHv7aQNGRvDKjo7T8K6EAfTIMxUgyke1LQmeu1N5Xqk9zkNUw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MDSOrMphcFM4JG7+EJJFg0BywoxLiADBxRMuUcK/MOA=; b=Hzfjxycn75PIdX
	u3Ain/wfpZWgyJmNDwwjbJxXKVCMQpXetl9LRvUav8tYlD4NnZnJi4t8tMBMo6R5lpcoXBEQ2W0wO
	rpD/kzLFN7Wvhvk7guI6fFJm8dIe0Hsml6EJy+EMYqdQCr/ZPqkr33UVKLnwbmCvUtK8EK+tFCpKJ
	Cz3jMgm4EB/2bFBGrOoyFAKGGhlybPws9yfaVD0s/VYRVi5/f0QgykYDSOhksQJgTTmUiylAoVp3/
	j6vj7M74FgWAz2f4DdYV0YAfpF6SN8s8HI0xHsP+pdH16JtjYu6PmTdY854kLkVe2mBH/WpUQmlkJ
	SexeqGCDrb5qy9HgkTzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeR-00000006jHX-0cKP;
	Sun, 20 Dec 2026 19:32:59 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeO-00000006jE1-1MMJ
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:57 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso1082543f8f.2
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795174; x=1798399974; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDSOrMphcFM4JG7+EJJFg0BywoxLiADBxRMuUcK/MOA=;
        b=lWSusnBzUbIk44spfB88Jpn5zj788jAzR5SfVtFgZKCDM1n45j7gs6fZmyyca3A6lJ
         DY0L/6ei8EmhMmcfKtmOkewcD/okIB4DDZ2t4NXOYBvUlycU8NU+iZ/b9WtETgLYH9L0
         ask8TGi7XffeLP3n7wdaiHKpqySPDKPoCHWuVYq5wZmItOy4TzIbMMj2kBZYX0D+0PLC
         gsvsQuwN0I6xm6DfoMCZdI6kTU7l+8ycw5PUDMPtnmY+ErNDf6nm1rjOBB8qwsqpLKHp
         6kzLEX42D/20tqCWGqs0XRxSANXGoxHVEZzvU2V0Dh+h5cnt2v98m6jYoEefpno/Dkt4
         ePFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795174; x=1798399974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDSOrMphcFM4JG7+EJJFg0BywoxLiADBxRMuUcK/MOA=;
        b=bOKrRaKKWaUPllJ3XYcTzATv/XwvrCg9ZWi+OZWipiFQu7U9laLpL4ewWsdwP9EyGc
         SVNZ/O3W/JZhabAmbOFqY6Awai/luHkSeOJ9Xqq7D2PWoQYICIyUR5MewoiaiV3YQtcs
         BolqmWxQAccBj0s1WzGHzDhnRkdJKqJ0C/edzMFpjI1vbF3C+6d2DC1S53U5lhPxVv9v
         fIXbcp06xkh7Vb1aRrIhYFlj3oD4CJanTjsU39a6m0o4qoA7I3wkp0lqV+m5zh3zvrb/
         VG0rsOGeBqnLZGErPbPR5mzHtPXj4RSlFky+6F6Qv2HFAc/aMry6WHzKtkZRS9nnUSPd
         x7ew==
X-Gm-Message-State: AB4q+uH/qA9UE8Zw67oeiaPYDL+WGsttAtRYSrdU5u7A0CGdkUmMsGan
	HDMiuPTMseEIIsETQn+o2ZvMKdHRmmsAmXZ0LBqIVrgsYPJAKFXQY3hh2XCaKEgf
X-Gm-Gg: AZFdTZdQpKX3As7/AYgJRFp/syfUtP3cqcmvrZ8fp0garQxKGXOIV6cEol3HYhHLlCD
	4BX6x3UVixYUDeM7vXHePHexlp4RfWg5D3XYeN4nRUIvgQRWgVcmw+uthHiFgvBfNrEB38XUqer
	PZJocFgygRRpP6in5JgEDkTnYsitGYP26xBgkzHkFUr+7u8zHV2EUGB1y9ThWh6DjvXY6jMC4Bl
	XHsLqlKJRMpnvI0bk6ZqfaMGpOGhAvEsxR88dE4X0ZN0mLMPyrXhF08XJWEzco9BDb4GJ2oQHcW
	yWfhaZQZW2dgyn/ijJzd5skv3QdYPfwJ0MWigo6xgS2M3jpIWFJawr0NhZxZfsVN6Dz7pWAQz4R
	3XlJzxICFGiiaEuVEvrKiGOn/qTmomFtI5NW6Lxhgoqi04y2roFnUloSPfWB0f+0HPaqe45QS7f
	u0I8KFuAN2ExwDtBq8mcsC2tJn/6zZ4xWarUjGFUYaG8jX8EnmMS1du7HiWAgS3MU4vkUhoUmyc
	JKSeWADuXQTfGK/dEUL6n+Tx1GxrVuSDlCGaZIsKknKK2udH+GXKEvCvyC0PWg6KJOCsITMbWT3
	iitEbyzDvboD1/koZ0hSrFc3+Qd+jLiN+KP1OQOib27NOudlT52EyiFJHNEymWQ82WCkbcoAVsD
	ulRAKvjzGW7Su
X-Received: by 2002:a05:6000:40df:b0:4aa:f8a3:3cf6 with SMTP id ffacd0b85a97d-4eee38ba382mr8251633f8f.30.1797795174424;
        Sun, 20 Dec 2026 11:32:54 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:53 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 04/12] RISC-V: lib: drop duplicate sections.o from obj-pbl-y
Date: Sun, 20 Dec 2026 22:32:34 +0300
Message-ID: <20261220193242.4121126-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113256_384214_B8DEE46F 
X-CRM114-Status: UNSURE (   8.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  sections.o is listed twice in the same obj-pbl-y assignment.
    Kbuild deduplicates the list, so the build result is unchanged; remove the
    redundant entry. Signed-off-by: Alexander Shiyan --- arch/riscv/lib/Makefile
    | 2 +- 1 file changed, 1 insertion(+), 1 deletion(-) 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:431 listed in]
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
X-Rspamd-Queue-Id: CDE62201E7D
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
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::431:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: ei7848qnb951kympyqcqdtowm4a3wmeg

sections.o is listed twice in the same obj-pbl-y assignment. Kbuild
deduplicates the list, so the build result is unchanged; remove the
redundant entry.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/lib/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index 6932480800..e7c5277e2e 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -3,7 +3,7 @@
 extra-y += barebox.lds
 
 obj-y += dtb.o
-obj-pbl-y += sections.o setupc.o reloc.o sections.o runtime-offset.o
+obj-pbl-y += sections.o setupc.o reloc.o runtime-offset.o
 obj-$(CONFIG_ARCH_HAS_SJLJ) += setjmp.o longjmp.o
 obj-$(CONFIG_RISCV_OPTIMZED_STRING_FUNCTIONS) += memcpy.o memset.o memmove.o
 obj-$(CONFIG_RISCV_SBI) += sbi.o
-- 
2.56.1



