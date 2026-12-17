Delivery-date: Thu, 17 Dec 2026 14:16:07 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeBL5-002uNp-0B
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 14:16:07 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D89DC200035
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 14:16:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4C4puZJe;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AQJWQQwI;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797513366; a=rsa-sha256;
	cv=pass;
	b=f/gbITtsPA+l6rOhoKyu/JGucwWij4NfS4j6m2pDnRE6V9yXbJhjBNvEKGn5vvjOaHAJv4
	KSel59B3ljVG0Jn87a5bFgR90NNpP0vWh+icPAWA7cB112qS/0ievVEIysdLvBhp9Xx6Vb
	K9MIXQgoz9EmH6CpdZU8ffXz1AOQpt5k316NDVlf9dd3snivjiTgfI/4O5/HFM/AI4OE3+
	diJRaUfv1mQ4ZgJJx9O/esu4qvESp+qgMPOBbw/HJPSobkvQoTSoGxAgYpHx4BCmX/HoCq
	ixXc3b8S9oGm0e032V+l4bs72StYZl5uVLGJyjf2l/EiXt4fYsSXLUewwOBDTg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4C4puZJe;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AQJWQQwI;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797513366;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=KS4zgx/CGfo+y7+6KtCMaI3GAl4dOmhOe7LxH0eGZLI=;
	b=RupGxDhH4LX1m6V09rxf6Mj/9OwXHi9Nt1Y5THMqAy6wrj3Vwz3V7Gx+4FlDFgVE75Yozm
	F32ovuLKRcXvgpP+1zeISKOE9hFsqfWenMDbFDIR6Rd6N43rh7ysEsuijQ9ro3mngP/9LY
	UVIpXGLQc9Nf+6P/6pB65j+ZDYHE/s5XMY8n4KcyuCw53kK5l4Ep2kdMPcZ3UaX/+vo9Py
	HJezune51OWhgo0IbGO1SvIcE9YIjVt1HddwFjguQp1JHHMEf21Jaxx4HgZnPQZgbaEfEd
	z4UCku5rR5aWe4DkX0AhPpHLrORmuv89WYUBnWYZ1GvKYfaA679A4DUAuKB6xg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KS4zgx/CGfo+y7+6KtCMaI3GAl4dOmhOe7LxH0eGZLI=; b=4C4puZJebVRCL/gzKedPXc+qdl
	lF0cO7+Tar3XY6F7a6fLMGjK3SOeqgn/ndYoL6dyxXGoQ2JIN7Munq/WYK+R9qt4P6oi5VPsJ/wo6
	2Ku1Fx4Y19pnqTolOJAGbb+53FN2DWXPxrE9Mo+LTHVHU6qpAItHify1mKC9apYjEvXGq3MVf0AAv
	7A+o+eWDYv8awJ4QygvAhJ+qT2riB+MXfdsd9TgyP9BtnoYAq/P8+vYjaut4oUP4xk52pjTgN4TAo
	WIRas4uOMilEgs1xIRZIJs9FTsqzY5f8KKveroDQ8XCcpYBJMmU33H5zNlDODBswQeMGm5c7yPOi0
	gSbfi2FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBJz-0000000GqyT-3qcD;
	Thu, 17 Dec 2026 13:14:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBJy-0000000GqyN-0ta1
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 13:14:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58DE46230F;
	Thu, 17 Dec 2026 13:14:57 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797513297;
	b=hWVgjVzLsjmWJmRd5KOaYX/bgH6TuPqGN/gspCmkvKprbawRvFuAuqj/q+sb+RmS3Rm+
	 XfXigPnr9Qjt5Im43lO0XR1nY/u3Z4crmh+yCgnbJiKuuA2JVrejGWk36v0BwPkehN62E
	 orrhkKTLXRtdjthTTloSEjW2vWi67kHO8LHIAYaaSBbGUTJskPbKVwpr8Kx7zNLT8FX9x
	 RykvfUDosQ+O/6/f/aP8N2kCY1WmesCKwUiXHleJicroUeewSJGTcz1fSAmHn1pW8GDNO
	 0eH2nkKum6RnzghFQjMJdDtHJ/i3ftHSAIMOgNQKj+7Iv3bN7F4bvAu7vDO+NzP7+8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513297;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KS4zgx/CGfo+y7+6KtCMaI3GAl4dOmhOe7LxH0eGZLI=;
	b=fHTgFqIqE7xC8lFSketnccuYEtgFCcKY72QDhT2z1jecWW9O+/Kk5wGPdlS09xb55h5K
	 p+UlFbbmYGeEtf4kG1l8R07ftUd6++Csb6JPcSqnx0tyAFtCLzXJ+c3SH9a6MX1WIZ45z
	 FU2AIAIbGoiRxdta4ucIBq4fI8Tc79w0dYS9fD0dpqPm6LhH5GI/FPUPwmmTT1VQ/CCL4
	 w1lYS/Xs67sTiRaRcIR4R2prsYyj7C1KH0BZFnaFde8Hq+cyRWcSC37BUqhkBANZ7eqYd
	 ecruKaXcVeLjBqGKzLa9cH5M1dVBUVSwDviG8U7KshBoTFTvF/MksUot1r8wtpGZxSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87E3D1F00936;
	Thu, 17 Dec 2026 13:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513297;
	bh=KS4zgx/CGfo+y7+6KtCMaI3GAl4dOmhOe7LxH0eGZLI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AQJWQQwIVwChiuWWd6hFGVcshERTO4w50X95Ha7zAeTsCsQjSUGmIApWCyziklzuV
	 xzYTN3kz5Pb26N6kGdO6LSQpd2QXgN+NM1DyQ+fxFa5p4DTecARwNF7z4S4H+phwDF
	 9Qk5hnW4qEMez52dFDYqHcAmAzzGI0HlQR48CcVE9x3zo2MiSPJ1io2VzqRqADtvVr
	 KNTGJ0m6EUAlxUiJZZcnx14T3k8NhXGIGLmxBqoUHr0Uc+OxYD7F4/kR3wvLcY9GNj
	 /ZtmI5F6K9hcQ2pmZ1IGaSfMgkODyJT4n/MHq6fpfa0iTjg4WkQzAdbrRd0KIN5zdH
	 Dle5FHpwoEKdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF1B654C6D;
	Thu, 17 Dec 2026 13:14:55 +0000 (UTC)
From: Andrei Lalaev via B4 Relay <devnull+andrei.lalaev.anton-paar.com@kernel.org>
Date: Thu, 17 Dec 2026 14:14:45 +0100
Subject: [PATCH] ARM: add Cortex-A76 define
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-cpuinfo-cortex-a76-v1-1-4185b8788c8d@anton-paar.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWXcShgZIepWmC8TBThdgQI2J8
 e5FXb7F/ztULsIVXt0OhVepklMDPToIX59GRhmaQSttSZPDMC2SYsaQy8wbemeRyNin0WZQPkI
 Lp8JRtmv6/tyuS//jMJ8nOI4/k/ZYQXYAAAA=
X-Change-ID: 20261217-cpuinfo-cortex-a76-11563525d0af
To: Sascha Hauer <s.hauer@pengutronix.de>, 
 "open list:BAREBOX" <barebox@lists.infradead.org>
Cc: Andrei Lalaev <andrey.lalaev@gmail.com>, 
 Andrei Lalaev <andrei.lalaev@anton-paar.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797513294; l=1652;
 i=andrei.lalaev@anton-paar.com; s=20250820; h=from:subject:message-id;
 bh=59vkr4MD819a7/IKCSHLiGuoVWWYPB3LgFSo0nUwMbE=;
 b=oSQYClyDSS1Bq2X0+rWumb+05hwmdiEUsAHkHdewbVLoB5k9BWUpOOsLEEGrvAW0EggYc+wq6
 OIh8ZuKCNeAA0FW9z9sUhbESfIu7giVHfcxxmXPERtTfL1s5/XZKiab
X-Developer-Key: i=andrei.lalaev@anton-paar.com; a=ed25519;
 pk=728nZXw7ILalhZmxQ0hPJ77AKRvsdNkq+v6XdryA5fM=
X-Endpoint-Received: by B4 Relay for andrei.lalaev@anton-paar.com/20250820
 with auth_id=496
X-Original-From: Andrei Lalaev <andrei.lalaev@anton-paar.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: andrei.lalaev@anton-paar.com
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: D89DC200035
X-Spamd-Result: default: False [-12.51 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	ARC_ALLOW(-1.00)[kernel.org:s=arc20260519:i=1];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:received];
	HAS_LIST_UNSUB(-0.01)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de,andrei.lalaev.anton-paar.com];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TO_DN_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER(0.00)[devnull@kernel.org,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_NEQ_ENVFROM(0.00)[devnull@kernel.org,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,anton-paar.com];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,kernel.org:+];
	RCPT_COUNT_THREE(0.00)[4];
	HAS_REPLYTO(0.00)[andrei.lalaev@anton-paar.com]
X-Rspamd-Action: no action
X-Stat-Signature: 4r6chsdukcf6a9z4wobzsecei5ebi6cg

From: Andrei Lalaev <andrei.lalaev@anton-paar.com>

There is at least 1 board with A76 in Barebox tree (RPI 5), so add an
appropriate value and update cpuinfo.

Signed-off-by: Andrei Lalaev <andrei.lalaev@anton-paar.com>
---
Tested on RPI5:

  barebox@Raspberry Pi 5 Model B Rev 1.0:/ cpuinfo
  implementer: ARM
  architecture: v8
  core: Cortex-A76 r4p1
  Exception level: 2
  cache: no cache
  Control register: M C P D Z I DT IT U XP TRE AFE

`bfetch` also returns the correct CPU.
---
 arch/arm/cpu/cpuinfo.c         | 3 +++
 arch/arm/include/asm/cputype.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/arch/arm/cpu/cpuinfo.c b/arch/arm/cpu/cpuinfo.c
index ab760922a5..dd3461897c 100644
--- a/arch/arm/cpu/cpuinfo.c
+++ b/arch/arm/cpu/cpuinfo.c
@@ -239,6 +239,9 @@ static int do_cpuinfo(int argc, char *argv[])
 		case ARM_CPU_PART_CORTEX_A72:
 			part = "Cortex-A72";
 			break;
+		case ARM_CPU_PART_CORTEX_A76:
+			part = "Cortex-A76";
+			break;
 		default:
 			stprintf("core", "unknown (0x%08lx) r%up%u",
 				 mainid, major, minor);
diff --git a/arch/arm/include/asm/cputype.h b/arch/arm/include/asm/cputype.h
index 6fce15c00c..9f633b1e1a 100644
--- a/arch/arm/include/asm/cputype.h
+++ b/arch/arm/include/asm/cputype.h
@@ -126,6 +126,7 @@ static inline int cpu_is_xsc3(void)
 #define ARM_CPU_PART_CORTEX_A55 0xD050
 #define ARM_CPU_PART_CORTEX_A57 0xD070
 #define ARM_CPU_PART_CORTEX_A72 0xD080
+#define ARM_CPU_PART_CORTEX_A76 0xD0B0
 #define ARM_CPU_PART_CORTEX_R5  0xc150
 
 #endif

---
base-commit: 1791be321d4d65779dd392aaf200acaf8ef93fc5
change-id: 20261217-cpuinfo-cortex-a76-11563525d0af

Best regards,
--  
Andrei Lalaev




