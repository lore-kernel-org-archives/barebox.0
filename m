Delivery-date: Sun, 20 Dec 2026 20:33:31 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMex-00405F-2x
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 69530205D14
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jmwOFu6D;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eLZAqo8T;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795211; a=rsa-sha256;
	cv=none;
	b=JlVkPHi3fQjsNI9J0HJ3ibTrOHqGuEw9A8zYlRNNGAXwa7VPhx9zOgg/r/2c5h0NQB1Cei
	6Q60u5uPmfueBw2MfXMFCDOPdojrQp2wPhZ1tH4xjFtRCz3r6m2Mv6vW/jIxzqF8qKDCD6
	dzNgxIu2HFB/tZ9do798JVt1J44AESMjZ8NesADAXUMiFESY0dJn2+veG0Pnzcfr7dCrjU
	NyYfRwPJrTPa81nfnRn3dZkN4fguvehNJaAENQ0m9ZeWQjkJTixl+GP0kifmySvIuE+nin
	lkByWRtiIpSTMx6A5kBjA9q5aJqaOyHj0k1h6lllfriC1txHTzI14M5qcVSkgw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=jmwOFu6D;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eLZAqo8T;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795211;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=eQAAg9yypjqbuKEFhlxNYmLEV0O3prXHNDg231XRzdA=;
	b=Le3473Q9zv2J2bIKmXtRenspgZOgnjmBdS4Peaa0II7WI7wTDgmhaVl9vnEudZhNE4NPj4
	MfGaXHR6XEAUcKIVyTajJPNlruBXOUgFu/oyf932KRbibtjYllJakJKmigzka2pKmDcmEv
	wz4x25zhvXAQuDdfK6HW6YWyfcyXOkZnA9X+Iru32LvyFwY5o5jtjwRhh6H3fZQGoPZeab
	HSZ3ah+qmcKhV7gtWVCW3FEV6gPWTHZof0Xw55X4b9yrA0CxGXRXXWEnAn5cJE0a9Vn2ap
	NwbzjhA8HRFHrqZS+oEOJFsniVMrcNYihRjL0aypyZwrgeHfCBcXZ2d3UhasGQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eQAAg9yypjqbuKEFhlxNYmLEV0O3prXHNDg231XRzdA=; b=jmwOFu6DZQMMSn
	qAfpGuG30H91YMUb5G3sYCw9IrNwq17RhWSIxT6fB2uajK+esVIVkDGTucDvXuPRLVbvKJL9ctG3Z
	lBvlgmFvK3jJ5aJO5DuKlADl3KoHmhQWjDHWWDGk44En3Gzm5Z4CHXMohibACxrrtUee5Y7J2zFkc
	Uxho211HG/DC8ks427gl550wUVaBZo7eUeKxkRjG96pfdgT4IV1+IhCh9QFAH0SN+1NTcmSbiRFIg
	K0J5ryKT3ZCB/vAwzASJHaB5X9nM48vOoQJBmjC9AzKYtvMonFzbY1NTfoNQg2U1vpbbJlqdoxH+W
	M2XixexDnpKu9Z/R87ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdn-00000006izR-1DPv;
	Sun, 20 Dec 2026 19:32:19 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdk-00000006ixy-3wiO
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:18 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so28319195e9.2
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795135; x=1798399935; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQAAg9yypjqbuKEFhlxNYmLEV0O3prXHNDg231XRzdA=;
        b=eLZAqo8ToGQQA+UeiBkwcNg5dfA16wOwJvCMPvjd7Lxjl3P01rAY/OTnKRG+PDdamR
         pmtkBkM1mEnm8eC39H6pGe4EeZ11HN+es0kn36JNGtOvJkB9xzBsRHUJJX0yrdrffSrY
         Q6j6Tg5nwadDSL36mi8YVAsAc8+k8WRUDpNSIOnc7UJbEKugYxuUyzkKIf48eaMEfikH
         msoESPZZkiOYYiQdwQr1+yKeZjQdqluhv/0XB+i77/Q3i9DVgo+24PWR07IHUhIJEsfS
         4QJPW2rels2eMRUt7rPO1Iof6ULB4shydxQOrW4nUpkd4MQl4Uu0/iHhCvA+qBHW+H7o
         wDOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795135; x=1798399935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eQAAg9yypjqbuKEFhlxNYmLEV0O3prXHNDg231XRzdA=;
        b=C5aYNHiQx5UarBuv52jfyvcN6jM6PWFDDC2sDFvM50XvLps+HdHJFWDI1WwdjY56AE
         1LMGOPXzoDT3O6mjfnRRdIuG8BYeB1nuKOAS2Cn+K8ORGxxWfWb5xB7H/tQ9S2ju8Mqu
         DpZ60JKxl957Q1Y6jMXOCL++oETrgT0OsF83x6CHHKesYz/1tQbdJOL0XZoogFYgQKoh
         C4xGBPmsyRLlDaDSz41UjHdOXJ4g7e4K1rBS8yQX3BgtEKjQwLBZQaRN5fdF7bHzq0jc
         OABsukJenc0uuKhMf8m80xbD6D6XcW0YGA4K1ce1VrK+e/GZkQZevJG7kEkwwAbtWPrU
         vxew==
X-Gm-Message-State: AB4q+uHMLzIxChuOC0EmqG5TOSkETyWdNeNzKEAV8z1P5h27B6HwgYea
	C8Kz/4I8t8c6uzwpyJZgwqfNJK+dnq0ncMacEHBhu+lgiDXhH6CZV4YNrSsJS2xf
X-Gm-Gg: AZFdTZfJxn1nPh8u3j3TnMgdznTlFTzkQJgJ68DkCSV5iI6xLT6egd9T3JDTdsuyMbH
	NRgbbX6XV6hT7Wio9GZnzlrKAZoMrhqLa+pQQdyqvrKvoNSMnKPAgSQ53t1UnAj95S7MenHF/c1
	ZCVceFKOaLNXIWNUBQyXNIljOKDxsSG8fO0QJhJW1Tx95XV6Ifj5Qb/y32OXl7MQbFqssUrDzw0
	0r6F+u1djTM4KUS4m2phHD5AzM6taOuNEwaKmH5mRE3L/G0sMaID4vP1AImZYZ8JE6u/IwryemW
	yAgNlV7zAcpBZMRfgfFhu9XJDtnhI51yobAGOt2aVq8B2ExKZODA4R3PTjjxSxYlQniy8/RFBSv
	jzmj4VOYFRjq4CXzO+VsDYZ18g1oUMGeoAnvXwcgoJv69gE8GFcuVQrM7bdZ9WRmtvlIn4cvGpr
	8UHMmXDUURUC1rpSLZjcfahwPMsLOvOXSXqOkq6pS/27Sf1O+YOXOVhio3btjdNK7X6BRnFZfiV
	3R8D4jgEDPU7WMfRLtDek2naSk41+ZFbaudGpwW7bFUNX4jZJw9380lBU+x45IMQZPgOL35vIgi
	BZr+LURjYoqXSfkl2o8dLNHNlQIXpC9B+e27U/5QHUi64Kh6myf3hswbLR1S93v5qBGvpaFwtAX
	4fF8uNJfunaGy
X-Received: by 2002:a05:600c:34c6:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdb24edd78mr76786875e9.4.1797795134957;
        Sun, 20 Dec 2026 11:32:14 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm5793265e9.13.2026.12.20.11.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:13 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/4] RISC-V: make the MMU option a single, S-mode only symbol
Date: Sun, 20 Dec 2026 22:32:03 +0300
Message-ID: <20261220193204.4120775-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
References: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113217_009703_02D2F011 
X-CRM114-Status: GOOD (  12.29  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  config MMU is defined twice: once in arch/riscv/Kconfig and
    once in common/Kconfig. arch/Kconfig includes the arch Kconfig first, so
   the RISC-V definition wins, but Kconfig does not merge the two: the [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32d listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 69530205D14
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32d:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: wu7tyus98xsfpis49zgdiffguqc5y9qs

config MMU is defined twice: once in arch/riscv/Kconfig and once in
common/Kconfig. arch/Kconfig includes the arch Kconfig first, so the
RISC-V definition wins, but Kconfig does not merge the two: the
"depends on !CPU_ARM946E" from common/Kconfig does not apply to RISC-V
and, more importantly, the second prompt keeps the symbol visible
independently of the RISC-V dependencies. A "depends on RISCV_S_MODE"
added to the RISC-V definition alone is therefore void: erizo, which runs
in M-mode, still accepted CONFIG_MMU=y and emitted a "csrw satp" into its
PBL, which has no supervisor mode to return to.

Hide the common prompt on RISC-V so the arch definition is the only one
in effect, and gate it on RISCV_S_MODE as its help text already claims.

Verified on rv64i_defconfig (S-mode): MMU defaults to off and can be
enabled; erizo_generic_defconfig (M-mode) no longer accepts it. arm,
mips, powerpc, x86 and sandbox configs are byte-identical to before.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/Kconfig | 1 +
 common/Kconfig     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 40a79b6834..b16e00191e 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -135,6 +135,7 @@ config RISCV_SBI
 
 config MMU
 	bool "MMU-based memory protection"
+	depends on RISCV_S_MODE
 	help
 	  Enable MMU (Memory Management Unit) support for RISC-V S-mode.
 	  This provides hardware-enforced W^X (Write XOR Execute) memory
diff --git a/common/Kconfig b/common/Kconfig
index 0a363dc899..ce65869969 100644
--- a/common/Kconfig
+++ b/common/Kconfig
@@ -299,6 +299,7 @@ source "pbl/Kconfig"
 
 config MMU
 	bool "Enable MMU"
+	depends on !RISCV
 	depends on !CPU_ARM946E
 	help
 	  Saying yes here enables the MMU. This is useful on some architectures
-- 
2.56.1



