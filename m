Delivery-date: Wed, 09 Dec 2026 14:26:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbHgp-000B4C-0U
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 14:26:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 9CE16200F45
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 14:26:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KAREILfW;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=fiMY4BTQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=hB8BNub9;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822794;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=71p2nRBvCZ2ctwApji6pCVgSYgqxQZgbA4YECNRG1e4=;
	b=WtbWRl6ji/Fv5powOQ99WlI8xgPhql9+HDuL3gNOZluvUdwZJvasLY18dW2nu9L6axhKJ6
	QcH93cT30MNX6elE9Q+Ir7OSizBABpQPQXWS3PmiquHDgKKAIu15KP1FJtOugFbBUi7Nwz
	AkVPX/5mvwl0wLwPWBXjoqzChiMcZZLVjibaa9qG5auwWrtilXBDEyy83rY5V9PnZ/tPCP
	LZY8P9B5OZD4VhhtfrqoA9MSEmJ7+pbxR5Vh7CnyRneKrWnCHVH0TQcJgKhLTaB24zYIPI
	0x+BvhszmwhLtrDFuYSKyZt5uU8MPoZHi5E9Y7NCAWa6ZFIjkVG2BjFZ7A45dg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KAREILfW;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=fiMY4BTQ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=hB8BNub9;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796822794; a=rsa-sha256;
	cv=pass;
	b=Dbra9YRIlPFe60XMHHhSrGIlOxncu895jJbI6sS27awkKDKmZTUQ3/6YGGW1BZ/kQ6K3/O
	29cShrDptXdBMLZ3EOfi7kX6TElgSlA8DqQJW7tfKS5+ITTJRj4EkgAZ5Te+krrcW8OIkp
	4DhWkgSZoEUCMeDZv+CXFSd+pt1q4lf0su+aBdv3CWElVLRdeNSsrz722SFxkFaVUxFyKh
	AZNYaqUq5E/SEQ8m/sd+4W1mkRadybsUHG/D9hlf6DqaLviUzBJogLy6yXCiyMZSEK4vdt
	VR7gPGwGOMLjcqM5iXQ0n5GGNCGQirDExzYZGCqK4Jj/c7E9D7cGT5x2qZOIBQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=71p2nRBvCZ2ctwApji6pCVgSYgqxQZgbA4YECNRG1e4=; b=KAREILfWWhhG2p
	iKT4ixc2BHcmIHs1soYY1XlgGOMw5HNYVNTvIXbUxQ1ZCRxGA0hcK792U+1rDWbidFeyqFVFEUm1L
	dHB/1T5c7hj77gijPn2Qejgj9za9n0MG1naAjAb3vrIWjLdWZznGg7TzzlIh1W1RjIFBe0Vo3wMcp
	dipfDWIy8VaUoXaRKWf84rRJWx8UZomql9dUR/JKujuRu4cWXrKzgGfDqvO7Ze+YGjDqDiqEUztWB
	TbQYtUsKS20Gvm4FzgcvR8DvmelVA9F5UvjEeaACrzbdHRn9pEod4xYlO56inxtPVHqi1OYJav+oZ
	mSYHMMycDr0M+9FrVd9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfk-0000000C6yy-196w;
	Wed, 09 Dec 2026 13:25:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfh-0000000C6xX-3yJA
	for barebox@bombadil.infradead.org;
	Wed, 09 Dec 2026 13:25:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=71p2nRBvCZ2ctwApji6pCVgSYgqxQZgbA4YECNRG1e4=; b=fiMY4BTQEvfZTRT+HIBmEPBKiD
	jMI2Ni2cnjc3mSJuji90OsqX8DDB3phnZnxo2+5xKercABClIw+pdDSS/47HDYP16X7EtMJ2HDMbg
	GEr/wMLjjR8dbf3SRxW3TBvAut5AlvCh93LSOiB06yuYx71w8eZPAuJdwbvLqCvuhi0yqRNFxZexk
	TiOttagNloUZ3/ZjNzaUyreATwyCBKIqDLzNAf9TZmLDynN4qlsrYsvmbwgxnLQnS7M2UL7aonATq
	nsJX90jkFdJXERu4nJ+7cDXDpF/XPT6WeGyopB4o210bhFLqjYcs0atvIundtz5duhV0KbmYnAKh+
	0nbGHNrQ==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHfd-00000000ira-0wV6
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:24 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0D8DC205BBC;
	Wed, 09 Dec 2026 14:25:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822718;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=71p2nRBvCZ2ctwApji6pCVgSYgqxQZgbA4YECNRG1e4=;
	b=hB8BNub9BMCDEyH3xNYxz+O/VxivwAWmphd8SIsKzrE8SF6HBvRwodcTeCyzDmBgYZz8Kb
	unA5z/2T5c5AFrVAHBlIrGTkLKYcL/o5IQt4cpiyz8KwBqP1d+IKFvfDQ14hM4YxyGwlXW
	71YHS300imfzCGq0r3m1V08BuE5Y49YWcAULeqHoDRKkTOJ8Rtbd8iBwbnSnkpEx9MJOSS
	qesrdtnPJp79jWhRyRwot4zzVjppnUa/E5oklDpIlT2+S3XnYJZGaoTUNgJ0GutSe7BZqF
	/2eLFyQTE+szd+E+YeF8ZTNEYyr8Y+K45igYzksPfnuGgHqWuPRYOJ0ovpdyPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796822718;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=71p2nRBvCZ2ctwApji6pCVgSYgqxQZgbA4YECNRG1e4=;
	b=fwoenhDYn40LE+aIgebf0HOosuTANJ2NmNPhi/buguYwkpHsxgmJGvCnLS4bJjTmtyUvfV
	5yIWLliffOolqkucLNJ69J4pu8h/1EjTs/M1Gztdjqdfcp+dd+oleBiAqO6W3yKSCKpYkA
	1/Rjju8uAWAd3luDE584i7AtI+lP0TInAX/uQAB94XD5QDAtYJ3bteG6hPP+oOaZ2yLptt
	JNLBA7/dCizq8rbx8qZzjq0qa8D257JUB8MyLj/PqjvctHzckoGWPaEUm45itMThPB31Ed
	y5uhtGQM0bLO0kfyiagH+Wpo8qA66qYqK9cAkeDATDTbRO+04+Rmyc6ciEhwoQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796822718; a=rsa-sha256;
	cv=none;
	b=KPA92Cyl9qjC+CZ7EuWmFnL/Ni75rMuvCSqMkWCv1ldWcihNKbHogOPZlzhXL94eNfWFo0
	/n8CnrHdXzSXf8wns+6T3/QjhX8BdSZzp/iNhZwcMIoUB/OgNoZUb1XlG7QD2gqbI0380m
	tbNmE9oGQfX0arveL+jOSdGSasYhL+oUu0PXSzhgO6DSD/STw8MPLzPF+UwienIAh75spR
	ka+6o/XRfUiaSbUdIliwW8SRA76A4zjEc34x6yPxPL1cLVTqAub1VGQMVU5Bg+uYuz3txH
	63CLNeFfkxqKt3MDOSoo8DL7E11B5YLuxHMltiz30lAjVVE5rAZPTDQRnjVYXA==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Wed, 09 Dec 2026 14:25:14 +0100
Subject: [PATCH v2 4/4] test: arm: add a QEMU virt target with memory up to
 4 GiB
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-4-db0cbf7b8bf4@pengutronix.de>
References: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
In-Reply-To: <20261209-v2026-11-0-topic-pbl-mmu-end-of-memory-v2-0-db0cbf7b8bf4@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Stephano Cetola <stephano@cetola.net>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1488;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=6E9GZZQUGRfKFiT1WufVOq3Z5DpG6cnq/cHp2a7029E=;
 b=kA0DAAoWGr0gcgpeViIByyZiAGsZVr2imxVB+3hpm7TIUAo3BXN+E49c8D8lwt4k+r2Pqon/k
 Yh1BAAWCgAdFiEEJKF4DhVI8ElZlhQKGr0gcgpeViIFAmsZVr0ACgkQGr0gcgpeViKg2gD6Arvp
 BMnqJVIlicDvXmjId1pnR+3ng43D1xBQG6RoNc4BAPTEM7+hlqo2W1x+3+itW+hQA5fGJwTKJxv
 qKxuWXT8L
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_132521_305266_FC99618D 
X-CRM114-Status: GOOD (  10.03  )
X-Spam-Score: -0.9 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  With 3 GiB from 0x40000000, the memory of the virt machine
    ends at 4 GiB, like the 1 GiB at 0xc0000000 of the STM32MP1. End addresses
    computed in 32 bit wrap to 0 there; without the previous patches f [...] 
 
 Content analysis details:   (-0.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Queue-Id: 9CE16200F45
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2001:8b0:10b:1:d65d:64ff:fe57:4e05:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	FORGED_SENDER(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_MIXED(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,pengutronix.de:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: t36of74rsw5c8smzomno1u9jqmhg8h7h

With 3 GiB from 0x40000000, the memory of the virt machine ends at
4 GiB, like the 1 GiB at 0xc0000000 of the STM32MP1. End addresses
computed in 32 bit wrap to 0 there; without the previous patches for
the PBL and the MMU setup, barebox doesn't reach the prompt.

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



