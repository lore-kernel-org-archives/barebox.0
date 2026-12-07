Delivery-date: Mon, 07 Dec 2026 13:07:06 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXUo-007I3G-2J
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:06 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3D3D32001FC
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KvVkOcXo;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sRJeivlf;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645226;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Fy8ASpYY5h/tVIDbx58ieG+N86gO5DmB5n19tX9DOUE=;
	b=Nzt0kuFT5EWiv+6hvzrX0FfVkX8qrbGptBqSHlPjCVwnkajyYVgwf81sctyA13JWSQI46v
	dkZvI86zj1/CsCVv/KVdF8daO/ySfxomRXUUdiPxTBkVwi4EzHYNbmYSH8sKIyK+Lnjfp9
	iQjGhmCI1ou3Dbu/OZpFlHdzykAg22d6iRM37c5IApHpi/+QoqtihX1yg1vmqWngkwyhsD
	+nh5VBb1R4dqDIG9YxB/atn2sBhSAzMNFKcHoGT/a9u9NyXpDHvmi3i9UUpVNHsrlSfrGH
	ef0LzJinzqOzLjlWi+av6/APIuJgnskvpQLIMsmsQa+mT+XWAccHoJRMW7/17A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645226; a=rsa-sha256;
	cv=none;
	b=Of3RCuzMo/56jqe6TNJ1bynlDLVZSznw9JhUMC2EIRSXWJVL37iDkqE1Vhx/95BdOohzpr
	fODFchRXgEv3bynePseHtHcz4/gR8ogfJ6AbSOdA1otQQI+CfgBFIz7u2jMvBFdO+J7oad
	xab9HIeiIqXx9BfHopVUPuyMoqB/JQNjQw9LiY+98PdnYPrCrDiBgUPxpwMcxzibgPhg/G
	/KiLLlU2JjFjlLrABckNkOy7KSGuZb+UxvFva/q4lH2mxwbx165fOF9LGW3bsgDnYztgda
	QBDIRFOB/TLzh8XLfMCToOv+M+p965FHcu92fa3WswkCfegJGVvJjthZhcNLzg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KvVkOcXo;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sRJeivlf;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fy8ASpYY5h/tVIDbx58ieG+N86gO5DmB5n19tX9DOUE=; b=KvVkOcXocwOXD9
	hoBSYz84kVNX3+VJLlNXU7U2V6EeB3ceyY389j1FQYyPgwpO8ejQ6hpx/bWxcr9+t4QpXJEjqB9f7
	in4knmw78fvawi9ryaGYs8hVZ/J0jyPDGEV0Cri8jCAp5g7A006BFTkwQUFdgqqVjWDMKC8pGpwRz
	rTrU8f2qqabxqULbz8PEGekCHgSixd01YbQAdIECMj3ov4yIBXhlfX+moRCiJBH7TODQDQJe9v9B1
	fXpKasv6+Np+Y+Lah3LAA9N1b1zdf7aFn5FIbj5XxBL2JPAYCFbrH2W9TAOKCXcSI02HrzUSsMHSm
	DJ31Wv8MeWmk3FKFqH5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQA-00000005UmS-1AKM;
	Mon, 07 Dec 2026 12:02:18 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQ7-00000005UkT-3JbU
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:16 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1430579f8f.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644932; x=1797249732; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fy8ASpYY5h/tVIDbx58ieG+N86gO5DmB5n19tX9DOUE=;
        b=sRJeivlfu4rUEgmFpFRYdaaOT7e5D3ZGGGU63ewgv1l+9CMsxlY0qHWPQBRG65Yf15
         vf8T1i1+hmf9WPh3W55L/O1Bdu6O3gTtOZZsfxBs1KRH0MrSlqY0QWU02KR5TUhxzQrf
         0KxaVCNrw5pIaEwH314xQQ+clK8p4XPErC10635MpO0Q0x8Lvef+/N6K3qWKGZyVKelJ
         xnFQ1D+g8jGdjxuXd7v6+Vt/wI72okL9VqUhsz5IGE+dPdmJb7lk8oXoMx1PX67vEmki
         HL2SYPFRwuLOSgahpsbpyV/8Dp1MnudDsfSWq4FZR60G8cgN2k8R+3Caqt1YIX65vG/C
         JujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644932; x=1797249732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fy8ASpYY5h/tVIDbx58ieG+N86gO5DmB5n19tX9DOUE=;
        b=OGXXHy9dMqZ1Uj4FHfwCtYuGrLlM8uoBWSoFEC1KvLYDVWUTO7TixL+YqfO5SU/NNG
         Uc2QciNtoAFBoCbootOrG1w4clZ5vOhJVk3CPp9/3Qci7ffnjKLhYEsM69kU599CDPt1
         oG8/4Hj69G2H4BYlu0DHQYL+PvLsiT32M+emyNb5ZYP0FbGFqiU1EnfvA2Ny89Aqkmbr
         8kE4O4NDknhIGUf9C8ZgmbBTpN2ad4FvzGT/zm+RFkhriw/9hf/bwaF5zMdqDbG64Du6
         YxjWDIAYt7o2sbI+eyJEy6kMaSH5QIzEdu8nqrlO0BGrRojHNydmuh32PZ/W0SVkmb/j
         6HOw==
X-Gm-Message-State: AB4q+uHPrN1CCdpiV/dQDZ4rjxjy3rPaMD+JQz0k38Mh8VxBH+pHUlP+
	FQ/Omj9AqY15W+dxk1hHTVGUSOFyloo4qgoPI6RjFLiQCsvICX07cc/Sag3PZL4s
X-Gm-Gg: AZFdTZfaqkHsrBKiZ9YS72wxEgca9cswXXVHMmCZYn1pEBbIVNiaNDIj7qccx5VM0l5
	T2dKWCUEJ5Ab5SSmVEnFQ8jgMW7Qq4a3fJhTbH08VTOvvc2AZUl1/UDHuDLQbR6v0WWMTyQIdsF
	ptxZDhuu+DBcMstynR7kF15lh+vrhW9a/g/JtCF3RTyBdscoqR0fPa23QVaXLu291loJGcvfvxk
	2VuD53KcSW4lJNLloOV5/+v/WNgBkyhjmacN2/Hxg1Lb4jeLZ23jr45pYLsTIUvexII3g3M3AGH
	SLCzeHO8T1cO5iSlAA3wDbBqbTukc2h0X11JMtDagUK1atyVYPE22v2SLx1+euDSsl+0RQmgZ/i
	UYp51S2nUKiIV7zBMWpBI2moIz/aDK9hrJqnrZ4sRhtEfZpotZptDcTQAibCqocyFQM5jLKPz3G
	6u0xLgXSZ3VFJrkdOCW9XZKBdatoWII+/kh8Tbp6BNhK2+Sc4YTatqbnlS0yQ5yu3a0RYZf6nPU
	ZBnXT84v0n+EBue7UNMaoA+PakQ/lwPtx1+e2eavPmJT8fmlsOJ9ayWtApCjv3isjPmzWzpNdCo
	AlQpqFf3JQD9/lQKjNq8X/IWq3Wn+ng16w==
X-Received: by 2002:a5d:64c6:0:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4d5a2ed6850mr12410298f8f.46.1796644929881;
        Mon, 07 Dec 2026 04:02:09 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:09 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 01/30] arm: socfpga: pass an __iomem pointer to readl()/writel()
Date: Mon,  7 Dec 2026 15:01:36 +0300
Message-ID: <20261207120205.1383217-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040215_880994_BCE85309 
X-CRM114-Status: GOOD (  15.83  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  socfpga_agilex5_write_qspi_refclk() passes the plain integer
    SOCFPGA_SYSMGR_ADDRESS + SYSMGR_SOC64_BOOT_SCRATCH_COLD0 straight to readl()
    and writel(), which take a "const volatile void __iomem *" and [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:429 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::429:received];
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
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 3D3D32001FC
X-Rspamd-Server: mx1
X-Stat-Signature: tp75u4ijjarkne7jjrtyfy6bntjkx54y

socfpga_agilex5_write_qspi_refclk() passes the plain integer
SOCFPGA_SYSMGR_ADDRESS + SYSMGR_SOC64_BOOT_SCRATCH_COLD0 straight to
readl() and writel(), which take a "const volatile void __iomem *" and a
"volatile void __iomem *" respectively. This is a type confusion: the
address is an integer, not a pointer to MMIO.

It goes unnoticed today only because <asm-generic/io-typeconfused.h>
shadows readl()/writel() with macros that silently cast the argument to a
pointer. The preprocessed function body shows the cast:

  reg = __le32_to_cpu(*(volatile unsigned int *)(0xffd12000 + 0x200));

Once the real prototypes are in effect the cast is gone and the file no
longer builds:

  include/mach/socfpga/soc64-regs.h:182:49: error: passing argument 1 of
      'readl' makes pointer from integer without a cast [-Wint-conversion]
  include/mach/socfpga/soc64-regs.h:182:49: error: passing argument 2 of
      'writel' makes pointer from integer without a cast [-Wint-conversion]

That is reachable on x86: with ARCH=x86_64 randconfig and
CONFIG_COMPILE_TEST=y, DRIVER_NET_DESIGNWARE_XGMAC_SOCFPGA is enabled and
drivers/net/designware_xgmac_socfpga.c includes this ARM-only header, so
the file meets a build whose readl()/writel() are the real prototypes.
The next patch makes x86 enforce those prototypes unconditionally, so fix
the header first; this commit builds on its own either way.

Wrap both arguments in IOMEM(), the idiom already used by this directory
in cyclone5-system-manager.h for the same purpose. The generated code is
unchanged; only the type confusion is removed.

Fixes: 5998c5c1b3ee ("arm: socfpga: mailbox_s10: add write_qspi_refclk helper")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/mach/socfpga/soc64-system-manager.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/mach/socfpga/soc64-system-manager.h b/include/mach/socfpga/soc64-system-manager.h
index a5df69855a..06597c0620 100644
--- a/include/mach/socfpga/soc64-system-manager.h
+++ b/include/mach/socfpga/soc64-system-manager.h
@@ -185,11 +185,11 @@ static inline int socfpga_agilex5_write_qspi_refclk(unsigned long clkrate)
 	if (clkrate_khz & ~SYSMGR_SCRATCH_REG_0_QSPI_REFCLK_MASK)
 		return -EINVAL;
 
-	reg = readl(SOCFPGA_SYSMGR_ADDRESS + SYSMGR_SOC64_BOOT_SCRATCH_COLD0);
+	reg = readl(IOMEM(SOCFPGA_SYSMGR_ADDRESS + SYSMGR_SOC64_BOOT_SCRATCH_COLD0));
 	reg &= ~SYSMGR_SCRATCH_REG_0_QSPI_REFCLK_MASK;
 	reg |= (SYSMGR_SCRATCH_REG_0_QSPI_REFCLK_MASK & clkrate_khz);
 
-	writel(reg, SOCFPGA_SYSMGR_ADDRESS + SYSMGR_SOC64_BOOT_SCRATCH_COLD0);
+	writel(reg, IOMEM(SOCFPGA_SYSMGR_ADDRESS + SYSMGR_SOC64_BOOT_SCRATCH_COLD0));
 
 	return 0;
 }
-- 
2.54.0



