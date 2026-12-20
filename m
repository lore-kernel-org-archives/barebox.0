Delivery-date: Sun, 20 Dec 2026 20:33:51 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfH-00407n-1D
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:51 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D53E9205CF4
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:50 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=47urFJU5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0o+zVpWQ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795231; a=rsa-sha256;
	cv=none;
	b=ghm9UpfHqJ7wFWZcAUQQa2NrKNiaso+8lOFgJgUBrqLfO3yFJrs2A+wnLGjPhNFaqxs4YF
	AwbjQJq299Ty5g23gXm1RuP0u8z14rrWF/s6AaXdoEFrvGzZJdNz3rL+CSxgIa0YJJkKe9
	ul8brmYEQg/kGvn7xe+OwWMQt08rvg14LsTl84Keb+MYWBSP/xCwlosdS+l+ZgT/R5at2k
	0XLwagJhfZprAUOjx6DSZkbHFBrVBBsm3GqaRP3KKr0lnW8oDeRdtaopC7VcdyvftUIF4F
	4KutP1023ldlMdA7FeDFzQjkDiTLchelJHr8fIpl8fJwLLCA6rcA1SNYd/UMsg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=47urFJU5;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0o+zVpWQ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795231;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=lra5jvEFpoCsU8WXtf691m539e2t7xeW38yvizQow3I=;
	b=YPHypa1TZxIrXEeOBtQLTIlNzXM+8f8Rw/Oqxl0gLn+HmodmImFC9PwvBKpPB/GouAPdMG
	/Gn/hD22k3wUkYP93moOzywmaWlHvauUa97yqq8upzDXqi9kNbdTygEdwjOTzBny76F29I
	ky3xRjme/7INO9Mued18TIFKTl3FoLui/3oh24rApEPl6IyecGdDuj/1np/4SiJOUaLK/w
	WdM+ih/uk5QW3Q0rgAyp/RqwoujUXNKtFk0my/nMc0AUlXd7z+fRR7v2BjGcPfoCI0PpVQ
	Xsbj+zg0HQztgCeN0d2lQ81K3k/I1xfEWv4lIcTgcjQGv+7gFa5NMG1MMu//3Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lra5jvEFpoCsU8WXtf691m539e2t7xeW38yvizQow3I=; b=47urFJU5D68fYp
	zsbyzm57f5nJlhnwmvpKKCdw4comOHXjZ2bmcyIGM19AFGRQNV0nRvL95b8GafCES+F+sz2X821KJ
	ihg5FTkCU5YUgmnnSx5fNJd51T5y3CUKQhRtaPv8UwRgpYSIAtaR7kSw1A5QvlNHxRDeykbc4AJ6k
	Pnm9diB7IivhhUreqWyNtG69f6oTbSepo2i6q7el01kKzu9zT0edRR4r9KkCNOK3JDOkHaD+v6XOE
	wdmpHKYKvapKqKAHl4QYVIEH+qr2Xof+u4u1ZjnhfSuQlIk+m23H1TlcapQlM2oEeJ7JppdnjrjyS
	6Eixn03PYCVZPy15lcLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeP-00000006jFf-07pk;
	Sun, 20 Dec 2026 19:32:57 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeM-00000006jBp-05GA
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:55 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2134074f8f.1
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795172; x=1798399972; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lra5jvEFpoCsU8WXtf691m539e2t7xeW38yvizQow3I=;
        b=0o+zVpWQApXZ8sIcUM1O9mvMKWedODH+4+g1j+1dRqQF5dVBmoeRvrEutOMreZGjhZ
         B82V3iZ3Xj76zbFGfQRVoS/BGg315YOWEqakesYDVQBCw14byXDwhlSI2AGY09Essa5f
         0AyLNNFqZhyLXojx4+AOTEi487m52+qRF2E4GqzsWqFwPSEALMgM3czeu0gM7/Nvu8gf
         egj8pyJZIG4ZvM0Dts+ndyBnW3BVaIHAA7CfdmxnZKiR2thz+uwtMX4I8DguNfwdzxkI
         GHVqvygzsMfH0vllOJmEAHbKAntfQ0xG2unIXcaLQ9XsiBULphCNVZdL/6vaTuh4P5nP
         gP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795172; x=1798399972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lra5jvEFpoCsU8WXtf691m539e2t7xeW38yvizQow3I=;
        b=Vgm4ErUIrRJ6UE0GPOCsK1PDK/kM2GOJm5C7nM9S2O1KW0ugeYxpPXCO0Y5odOOYs6
         oT7fr+VHCoknqWONsFEZf9cJSDB0h13bycdG/4VfNARZA/2odha8J90/QN9V9OhbuAuw
         l2k8MDW8VUCMS81+82jvfWAq4GK0QONu6YkTH569OWsOGhdiVk5CsgyzRjNVQxkyJHfc
         9QpfOb7WpTLP9ePrRZPZ82yAOcdidYnK/GV9Ycrvg3uaor3GIGHYgxU2c+Apd4Sf0Ei3
         eSsZHipjSO+hqM1pY8o5iUeWBb9v29gGYJ7qokBS58Jd2M4vCAjGIZd0zHuecopF3RMM
         Souw==
X-Gm-Message-State: AB4q+uHLE9vghyQWne/n4PEsi0EG1M3Tk9Z1vTjTSZ/tKLTGE/ne38ax
	vPdSzT3oaw0pYj4Xp8ILilngBP1zjf88sEr5i0NHtzPfTECLNdmDOnNr70ZtFoA0
X-Gm-Gg: AZFdTZcr+U0MT9czfD8mmtmqBq42vD93yZy5qUxlIee+bETXhGq6zzIrvrIafB8n20Y
	l8ve+A/mDC5HKx5ltcsF+keEeWdo+cvNYUTXEIoEAnmRfyi3TcxNUz1grCzkDM26pYSYmIzBJN/
	Nz1ViRIkZ+cVG4JHm1Lowmio6g/PH0LmGPsz2suuc0/FljxYllyX2yXdL0djOzo1+LTcMlsRiDP
	rDCo8N8FYaufgeKucXAib5YGv8rAihm4+G1JmPkSUnV6wh4odxY5e9TOyeKimP65YoYQQkUw1B5
	US1OCYVFTg8pLYz0e3ubT+cjrZFb+z2QIzflOXS9Dkd3ASDvHV+7WOQyBBUG6jkB+sH2xD77uz3
	097TfWHoh0bJbPQZl5NZOKgoZxHMzR5sbD5nYRFBgzdi+Ueyk2jb4tuioaiECo5Odko23+yZelW
	GMk8IAvCUCKK/GrCmjlquwmboxEvQNeurcKMcydluV38J6oDzGVtDBQn9G6OxaQn3e49oGjOGY/
	bOu4SH5BduQZXqWF+6tQ3iNcjK09LJ3xUTslDPCF0eLOQBQ4dX5eUbQ6sBlcfhRccVJyxBbNBjf
	ppf9Yq0uiBDsbHgStE6PS6AckiHG/A/+fux0mbeAtVRXe1Izf1zBV5x8lgzDNx6zzRshBQ11QqT
	rE2TwMSw0Shl1
X-Received: by 2002:a05:6000:2887:b0:4ef:c756:a421 with SMTP id ffacd0b85a97d-4efc756a55emr2145458f8f.18.1797795172380;
        Sun, 20 Dec 2026 11:32:52 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:51 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 03/12] RISC-V: move SOC_LITEX out of the CPU features section
Date: Sun, 20 Dec 2026 22:32:33 +0300
Message-ID: <20261220193242.4121126-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113254_073807_60230C8F 
X-CRM114-Status: UNSURE (   8.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  SOC_LITEX and BOARD_LITEX_LINUX are SoC and board symbols,
    but they were placed after the comment "CPU features" together with RISCV_ICACHE
    and SIFIVE_L2, so the LiteX entries appeared under that head [...] 
 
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
X-Rspamd-Queue-Id: D53E9205CF4
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42f:received];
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
X-Stat-Signature: zwk5gu7mbgjw6hcqxp5kei5wwta6d5pd

SOC_LITEX and BOARD_LITEX_LINUX are SoC and board symbols, but they were
placed after the comment "CPU features" together with RISCV_ICACHE and
SIFIVE_L2, so the LiteX entries appeared under that heading in the menu.

Move the two symbols up next to the other SoCs, leaving only the actual
CPU feature symbols below the comment. No config option changes value.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/Kconfig.socs | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/riscv/Kconfig.socs b/arch/riscv/Kconfig.socs
index 41f2672205..729642e603 100644
--- a/arch/riscv/Kconfig.socs
+++ b/arch/riscv/Kconfig.socs
@@ -128,15 +128,6 @@ config BOARD_ALLWINNER_D1
 
 endif
 
-comment "CPU features"
-
-config RISCV_ICACHE
-	bool
-
-config SIFIVE_L2
-	bool "SiFive L2 cache controller"
-	depends on CPU_SIFIVE
-
 config SOC_LITEX
 	bool "LiteX SoCs"
 	depends on ARCH_RV32I
@@ -151,4 +142,13 @@ config BOARD_LITEX_LINUX
 	select RISCV_M_MODE
 	def_bool y
 
+comment "CPU features"
+
+config RISCV_ICACHE
+	bool
+
+config SIFIVE_L2
+	bool "SiFive L2 cache controller"
+	depends on CPU_SIFIVE
+
 endmenu
-- 
2.56.1



