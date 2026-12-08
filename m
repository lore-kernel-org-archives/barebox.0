Delivery-date: Tue, 08 Dec 2026 21:40:42 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xb1zO-007muy-06
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 21:40:42 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 81909201AF4
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 21:40:37 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=g67obB6v;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=a2M3M98q;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762437;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=fQQMgmM72u9rO159wqqEFwAi9AV2NulU73tIT2cySwM=;
	b=I8fktkaOCRpgoHuuP5bY5n27nKGQKB18BAKqO/eCVKdgV+7fudbPPsiU1HltzYTPrLLbZh
	o0H/ix/vYIb6ls6yvnhlwLTPJATdDscuA3TAAStL+69oQcrHEylu36AGISGp+Ox3uW5V/x
	qKBUvPc4xuILsaWxaoN9EGWu9GDf0GepVc7RqdvbvuoUDNvVOn4y6LUgj96BWxMf50gvdQ
	wQMIrsT3WTn0+2GEaRYsARkAPsbMF/XBSr71L1sIAY4IRAVg1ZoSQbgv7C3PkNqQbradw8
	q7L1gW9AkoQYPJUgXcrDcV3/HHEfpzP47PDxwmIk+SJOVhN/NAp3zTpeATpzGw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=g67obB6v;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=a2M3M98q;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796762437; a=rsa-sha256;
	cv=pass;
	b=KQZoxZfCVg1fMyALpk7gywsd6P6672eS4c4IYQywOvqUS6iQy/AVYfyS/aAgjnZZ3TxUSp
	zmMVhDFczg7M2Ucuc7daiAAieYdL35GT3JVc9tBjpYF/8d6TltVTcRWIePcLJOLNcs3Sjk
	WI8iLFhcuRtLjmyLGAMIglZ0sg+vmuYd3BQGm+gsIIqStagZcfddrtwzlOD2NzVWWNi0Iz
	E3YwkJlCl4b5MefHoEs7YoHBzx8J3z2jaeHzxNwkRSfJehgYWrGs4ScmWm6+AJOY/nok84
	zuSYqu/IukBYK0nSuJXRZ1BgjtP6l2xIuE6auBHtKuvvbhl2mcjRRpa7xqmqpA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fQQMgmM72u9rO159wqqEFwAi9AV2NulU73tIT2cySwM=; b=g67obB6vf+wf6k
	SyT4hbkx316Yxr/cUzhsTUkhEYOZt08c9A/iI5JNVrtZoU3Tvdc+121AXiD56Ee9BoxHFA/7dL7hw
	dQGjJvO9CwvNlXVD7kZI6ZHoN2bIaeFdAIBJcCxvTKBFtmyiaAmJhm/lsRhHb2Vsb8aKHoUlXTMiA
	bFcNu0Lak3AVybokGuQkJhk3HO/5LizVuzjrVI8usjQfY2trr2gCXa90U1b6bXQiuyWvUPRB752g3
	RrXhqko+/eAxivg/9trEOxE3AjYwv/4RrETsnYVJgcLNUazESbvDT4iEbZpv0ujXMijd54X4S/X7B
	glCBkAYJji3bEKMp073A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xi-0000000AHVf-2A5J;
	Tue, 08 Dec 2026 20:38:58 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1xc-0000000AHTF-3wpg
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 20:38:57 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 339B1201923;
	Tue, 08 Dec 2026 21:38:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fQQMgmM72u9rO159wqqEFwAi9AV2NulU73tIT2cySwM=;
	b=a2M3M98qCOdPTXCEHKppyU7u3P8z0zmvH9jcy951lU9mZXN+VwwHPFr4nov8BODNCYgyZ6
	s3FFmujQV0J39R+M/6whI4FKP/6yl2gMrch6Rly2pF52GmFzTA+O38Y+21BkiTaXTlQ+eI
	j5yJgYjv1tzBsQFInApbXAjX5zED+CgPiVgBrfYSs/C8dzFHr/GHeFh5MbObu/Mgb3hSSZ
	rAPu8UDOwaOZ8pikCiWgyhJU/DQwLqMnJNyWU4TLbQKQA7Yyqx5xsiwRFw4IOUmnlJoUKI
	YHFPyLX264TRLOFXorS9cKL83mFvsTpH2JdR6hBLfv20h5M3cSkOF2OLQF3B4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fQQMgmM72u9rO159wqqEFwAi9AV2NulU73tIT2cySwM=;
	b=C37DuJxKn3YQRirzld5nPdxxwt9HieGfAn7I/EePWgmGEB10Q8nge42BXoa1hB50zOuFUv
	4MMJysGU96ICbWDlA/it08upLtJfOP/fxe4VVhT7t+P/4AnX7Mo5NNMqBGfjHn0NshA0qe
	yBX8Tm6wcHfLbw5u341vMsSee4OhVoPIN4GCL8P+UbemK4KelYRlMq9aoaYI+ACEzkp3rJ
	xC7xW6VZLnB8qsYhIH5uRCErVH62lwn9+M3bqXnrl67MQa10UggNyDLegy3oThAcX2cjsn
	qzCdkeDchdVA2TafJpeU6QL8orQ8JzhYoySeDce7fA29shzog5hESHTwSpL1jQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762327; a=rsa-sha256;
	cv=none;
	b=J5gcdvF2TQi3Ct5NPvERINQzD03+aPPyes2J3xHSAP9CAN/xkadVUKgs9haOW2fkR6yDIQ
	WnWBP8sDBllVxvp168Pg7X4WKvdSFAHHe2CbfePtx5ojkkw/AQxZG6Nl85nvsnZR8965jF
	BLZFSEPMP+ZZLthIRYnhq8sFxGwNyPCbLTKc1cgxRROaQtUpdtWU0z8csxGhsL0gFBq1C1
	orStuU7UMczCnmUY6waREUQGy85e1A8P7pIp8l7+aZU2/0cNfdXwOk2G0xCfIKxWM7PEtC
	sgraGQygOhIXw6LgyFNyqjoZTve/lbVkwSNmTcAVP+t2tFLOwIkPrC7Zama5iQ==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Tue, 08 Dec 2026 21:38:19 +0100
Subject: [PATCH 1/3] test: arm: add a QEMU virt target with memory up to 4
 GiB
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-1-8fbc2d1ccdac@pengutronix.de>
References: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
In-Reply-To: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1489;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=vkL0nc1PUVEXftUlFJhhGkocjbpUGEYmuopnfYva9A4=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZE1iWVV2KzS6b9nsTy7dmMxK1i93MClrVNUjcrM1yT9
 9zNf/uUjlIWBjEuBlkxRRaVhRV8oh4fPCOniXDBzGFlAhnCwMUpABNJU2BkeLncIexrr8FhEaam
 tNKfyYc+X1r+Up+z6N6FxplHf8isj2f4Zx2SsjHz6KN380MYXv7f8Lw97Eha+MmQzcqa+84KyfK
 3sgIA
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_123855_990774_EC95B4BA 
X-CRM114-Status: UNSURE (   9.33  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  With 3 GiB from 0x40000000, the memory of the virt machine
    ends at 4 GiB, like the 1 GiB at 0xc0000000 of the STM32MP1. End addresses
    computed in 32 bit wrap to 0 there, and barebox doesn't reach the [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: test.com]
                             [URI: pengutronix.de]
                             [URI: a.com]
                             [URI: atom.com]
                             [URI: b.com]
                             [URI: strategy.py]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: qtjhsrp87s85ronyg9ujpsh1zk411zqa
X-Rspamd-Queue-Id: 81909201AF4
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]

With 3 GiB from 0x40000000, the memory of the virt machine ends at
4 GiB, like the 1 GiB at 0xc0000000 of the STM32MP1. End addresses
computed in 32 bit wrap to 0 there, and barebox doesn't reach the
prompt yet. The following patches fix the PBL and the MMU setup.

Run the multi_v7_defconfig tests with that memory as well.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 test/arm/virt-3g@multi_v7_defconfig.yaml | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/test/arm/virt-3g@multi_v7_defconfig.yaml b/test/arm/virt-3g@multi_v7_defconfig.yaml
new file mode 100644
index 0000000000..439d806a82
--- /dev/null
+++ b/test/arm/virt-3g@multi_v7_defconfig.yaml
@@ -0,0 +1,25 @@
+# 3 GiB from 0x40000000: memory that ends at 4 GiB, where end addresses
+# computed in 32 bit wrap to 0
+targets:
+  main:
+    drivers:
+      QEMUDriver:
+        qemu_bin: qemu-system-arm
+        machine: virt
+        cpu: cortex-a7
+        memory: 3072M
+        bios: barebox-qemu-virt.img
+        display: qemu-default
+      BareboxDriver:
+        prompt: 'barebox@[^:]+:[^ ]+ '
+        bootstring: 'commandline:'
+      BareboxTestStrategy: {}
+    features:
+      - virtio-mmio
+      - network
+      - barebox-state
+      - testfs
+images:
+  barebox-qemu-virt.img: !template "$LG_BUILDDIR/images/barebox-qemu-virt.img"
+imports:
+  -  ../strategy.py

-- 
2.56.0



