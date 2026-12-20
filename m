Delivery-date: Sun, 20 Dec 2026 20:34:12 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfb-0040Al-3D
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:34:12 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 43A65205D0D
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:34:11 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=n7irl8Am;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NpWQVBP+;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795251; a=rsa-sha256;
	cv=none;
	b=cVpBpqAuGqifMeL5N32qifPhYG/3OtUFUDH8pKMY8qnA286A0iPf5VrKYd9cnedFXUMlz2
	Xf5EIOLk3dXAA5s7HHVn2VcAK5efQ/8XXEWl+BprAm/VvnxFsQnX/z57UG1QYROzX0YdoO
	JVrlpO/UWKoThiqKDRpV/KL6AjZZwokabBsViasWHXJbW8MK/MJor9+zygWSCUQ68u+KOM
	r6YX1r/tGe7fvamhZ36oIj5aB58MGjs0wbJU0ZPewHvQSubPl/cSn7hIFoXXmP0sqNfhtY
	2/N0cun+JRoJCWAJojV17qUnhepNk9qqQB9qxpln9NBniQFBe1oBNEuU2ds3dg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=n7irl8Am;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NpWQVBP+;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795251;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=YhAAglqNZLxCv303sVcYO3Wsc8ABJ2DYZCrxKpsrEwI=;
	b=U/fUkAsiV7F55NLt8YBpAkIQPPzaRLb7shDfm5H/o8daAdU7jx/7t1ra6RpdXYNzXxvWd0
	SGVGI4UPME2GOfytJWtdwIZ9LIIksPVND3G7/hGCplV0JbPRz246smXPqlYswWfqPLBfVw
	UMz7f5/CcT1437fKTr979KxGYC0vbJDkeaQQc6t4vof1mMIT3GdEZwQ+wbJA+NNaIRVP/S
	E+jkkMIuq+WNytrdxWBGnbJBA89lfIEKiLcl5k7pw1liZSnUrkQVAWqGnH45OSujyvPb/H
	VXUjbDzkbneAhyWegI7SKVN4vOCIZjKVlNmsGHYg+S4GA0y2e/MPHpLP9XA1OA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YhAAglqNZLxCv303sVcYO3Wsc8ABJ2DYZCrxKpsrEwI=; b=n7irl8AmVTImX3
	mqpsKtVuQ10uMdm/bxszHRtZQiVoRXzOzn1PEtqpb/XsFe5NQqTFLxXOU/Bt+zVtvfPyXS+opBRcS
	xf3EcZxOGpQyX6bq/6nfuu5fksSBS4U99JTtJc+CftoXG2+a6NMXnSqEY1qJSKbaCOsr3C8AzNWoZ
	NnMgo0ZlMA5kgES/OFof55JT7919XGhvtA6CdMRd+MQZVwyJGJLVn8/ulphWcRDbhMVQ9BPiRCsbS
	/XYePcC+kqxngl4AXg4Q9+4K4h1YMRs+4cA1WBoc+MbcJlahQsXgSKKCZbqYjSE8YY1RmqO0Eax6P
	jksMapaqUXH/WMKvY86Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMef-00000006jWZ-3A8s;
	Sun, 20 Dec 2026 19:33:13 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMec-00000006jUC-3YWe
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:13 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so32794195e9.0
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795189; x=1798399989; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhAAglqNZLxCv303sVcYO3Wsc8ABJ2DYZCrxKpsrEwI=;
        b=NpWQVBP+LP3+aKyhrQzMZ8R2ob3xt95xWkFWHAmS+fb0QEoCr65pj1Yid27zRC+3hA
         dHyKhV8xo1PfP5rWtdTqklvnpblNG2o8BffJaWw8UotobtdHKqX20jhixo59AAAzGZ9M
         au70S2QR+Qe9RChuigCz9yduNEzCltUju1JYE2Cv4oxeqtKN7hXjQM+7N+gik2CsO5eW
         MYgZJ8yl4fNqTs/G5NDtPlQSxb4zEInc1753eQOYCjRsucSH+z/UqTZwjUGLMxNxG6nr
         +GLl0gkppBYhhS2bN32HhYs007NF2dOc+e0T/Q3Me5nRp/UGvLNxaI0vjGiPl4KPsW9A
         T8gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795189; x=1798399989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhAAglqNZLxCv303sVcYO3Wsc8ABJ2DYZCrxKpsrEwI=;
        b=cn8x9fT8B99eHPPuBKbGdhUkFs9RmavfvI+AOP1T2BE4i9LuRxDMAz8qTQSYMVzWIz
         B93HCDomerVl0l/kLVhqE0SEC+uGcOOK/rVqga6VkGrSTZEewRLwwDUoowFLBO59XSre
         ywomL4siZ//VLSn09cWxm/1Z4E+kGzD6APXXK8xN1Wdwwt5AJKBYGAOWdTxOpbNXRwQE
         +HBrOesNJ7NDDkvjJ/ckrtE+xLHqMyktpInLnOiF51k8iYIdtlBsAi2bI1mbpLpQYLW6
         SkuMEBt8P448fk/C2x+RT0U4ZYjJ3hCRC7V8xQCwnrDN5X0DB54OEmMZQnRlwT0wH3Sr
         5OdQ==
X-Gm-Message-State: AB4q+uH2l45IvZPAk1AOKx4M3Cc8FMzijPjy+Yq3bQc9ygCkAfcYQDj/
	0JsOLvSZ9wMFRsyE5TzntY7jbIoni6Vn/6Y8D8jKtYA7oOOLO2dkF3xVbetvYtbj
X-Gm-Gg: AZFdTZd/dQw9vsROIjeAFPd94LWlLrmAtK6X4mRxETd8VRi22TJUk4vPCavurmjHl7D
	imAj2WeAvubD64uIjfoWl4hqlBcFoOt3Nl9jwKiNmbdqpyOH99Z9FD0WsiyTIgzbBWB7YqLxbB5
	LQrBlXyJKn/HBWhyOJ6rcvTNaf3CkLcu4GhYvDTLB/dZHyXh5X22naEiPBK7LPquBLEOKJYHFip
	iuS+YcGSxHfRqv3dBRtGd/0nKOKU98bvijLLOUBwzwxZVzyT14kNXF4BG+QzquMlgpMcudLH5Nt
	6wLsDdtoeqTuE4vt2e09fgnLnbZxQ6ehFzwXj/+d8dKmP/EQaz7VrlLUugmZhAkzEL4E4R59pSW
	zjyv1NNd3YI3CX2DKrpkUYNPMc7HUEi0uaOk2iXEAWIS2xD3L9j5yrxKlnl2KI7rm9V61NKeJfo
	HMZJ5ALaQUqWSRRcrnZFG2mW/FD/16fB9RskDNz8+QH64HrSNL/ksgGvg0mZLxPc188/akG87SW
	/iIUyqzdhSGhEhh8Qygx5hqiT8q87arklci2bcnhvV5SLa+R1LVcH9LDRme0sgaFpPZP0jl2/ep
	H5a8qpMtmzkOKTo19Ude/X5AaY20OURNH2F8bAJupBxD0ZWZc2ljQFTrfjOwuysTKGo5e6VetEI
	FS+zcmaYGDpq0
X-Received: by 2002:a05:600c:4692:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdb2540394mr90925385e9.5.1797795189053;
        Sun, 20 Dec 2026 11:33:09 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:33:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 12/12] RISC-V: document the HiFive and LiteX boards
Date: Sun, 20 Dec 2026 22:32:42 +0300
Message-ID: <20261220193242.4121126-13-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113311_317573_84CF538D 
X-CRM114-Status: GOOD (  12.91  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  riscv.rst covers QEMU Virt, TinyEMU, BeagleV, Erizo and Allwinner
    D1, but two of the six supported boards are missing: HiFive (Unleashed and
    Unmatched) and LiteX. Document how to build them and what t [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32a listed in]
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
X-Rspamd-Queue-Id: 43A65205D0D
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.98%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32a:received];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: xabx3i1zkgzncdy68jo5ctje9ykibaob

riscv.rst covers QEMU Virt, TinyEMU, BeagleV, Erizo and Allwinner D1, but
two of the six supported boards are missing: HiFive (Unleashed and
Unmatched) and LiteX. Document how to build them and what the resulting
image expects, taking the load address and memory window from the
respective lowlevel.c.

HiFive runs in S-mode from the start of DRAM and takes the built-in
device tree, LiteX runs in M-mode and is started by the LiteX BIOS at
0x40000000.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 Documentation/boards/riscv.rst | 39 ++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/Documentation/boards/riscv.rst b/Documentation/boards/riscv.rst
index 33982783a5..f2ad53b019 100644
--- a/Documentation/boards/riscv.rst
+++ b/Documentation/boards/riscv.rst
@@ -290,3 +290,42 @@ Now plug in the sdcard and power device and you will see::
   ...
 
   barebox@Allwinner D1 Nezha:/
+
+HiFive Unleashed and Unmatched
+------------------------------
+
+barebox has second-stage support for the SiFive HiFive Unleashed (FU540) and
+HiFive Unmatched (FU740) boards::
+
+  make ARCH=riscv rv64i_defconfig
+  make
+
+The resulting ``./images/barebox-hifive-unleashed.img`` and
+``./images/barebox-hifive-unmatched.img`` are payloads for opensbi. The built-in
+device tree is passed to barebox, so the payload can be started by any firmware
+that follows the S-mode boot convention with ``a0`` holding the hart id and
+``a1`` the device tree::
+
+  qemu-system-riscv64 -M sifive_u -cpu sifive-u54 -m 256M -nographic \
+  	-kernel ./images/barebox-hifive-unleashed.img
+
+barebox expects the board to be running from the start of DRAM
+(``0x80000000``) and uses the first 128 MiB of it, so make sure opensbi does not
+place the payload outside that window.
+
+LiteX
+-----
+
+barebox runs on LiteX SoCs with a VexRiscv CPU in machine mode::
+
+  make ARCH=riscv litex_linux_defconfig
+  make
+
+The resulting ``./images/barebox-litex-linux.img`` is loaded into DRAM by the
+LiteX BIOS at ``0x40000000`` and expects the device tree built into the image.
+The defconfig selects HAS_NMON, so ``CONFIG_NMON`` can be enabled to get the
+nmon monitor in the PBL for boards without working RAM. The console runs at
+1000000 baud.
+
+Note that LiteX support is machine mode only and therefore cannot use the MMU
+memory protection available on the supervisor mode boards.
-- 
2.56.1



