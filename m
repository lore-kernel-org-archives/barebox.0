Delivery-date: Tue, 15 Dec 2026 15:46:10 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTn8-002FMB-15
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:46:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 950702021DB
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:46:09 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ePS1I0p+;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rmfgiAsL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797345969;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=A/nQXKAy4Plw/mIp3XKlJaOnK7x/M3XBK+n+MnoDxcM=;
	b=UWIhrgbxDArZx4QQCP7M21oE2GDltZnh06YinFI6CSHICImFbv4HupY3VUfMC5OJo/8e9P
	+VtethHEi5ob4O6HY23wS8hKqJWsj1VWRhU109tp40MJuOXvSgquaMcrCALjlaL9VBOBjN
	tJd6V4fMW/cEc7b1UAx5NxYmw6r6IKH1Jdc/Oyb8+452nt1AiEKJqFEqYREW/Twrv5iss7
	7nAEgkfihrMRAIMLl6QEbGctTkPKDPBxnjRPz0RxBRF8LCaO5kIR/JVaInmjkOLGKrfCBE
	7RbVbMg7wokq7qmKjGWma4AinJ+JyHr3czO7qcFOoaXON9+tEW/MPIXTCMJAGQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ePS1I0p+;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rmfgiAsL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797345969; a=rsa-sha256;
	cv=none;
	b=Go1QYziw5iaHUeRaC7Zia8FxsNWISR7mJxKUZ9yEBDlNK8QTGdQIc9PTiIEfH0jQUaTYGr
	UFZjKSvzt8i8dJn21e7LXtOReA8/BHzbw0xheS/336WVae47CTlHJ2BcBe53xl2xNOuc/7
	rffBCNVUkohsf22HESOlsHiYfTPGiVNxk8I2D5nWjimJV7y130AxSUrIwfWwFHtH2awJz3
	1Lj2xgq4oFcakggKGiH9DrArUvMsWDaCTzQsLBrFgoKIHo6w8O6Vca9PpHXtD6xpdOppgZ
	89C6qGEoYi2L8n/BjS50yOWdKaTqf3FnnDQpnfpXaJ4ORUa2PT626xuQsz5TMQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A/nQXKAy4Plw/mIp3XKlJaOnK7x/M3XBK+n+MnoDxcM=; b=ePS1I0p+3jblaS
	/8XgIiY8k1Y2Xa93CvwDC4qIiny3JcCw6UBLX9b2eTHwDx2jvY+2Og7xZPmPghTAbwXaoHuFCjIN6
	4cb0HllFamNbYoUICKcWb+n14snGcEPZu6DBAsDBXCNOah6+XLYkoMAuE3feAef8d16aEQDKAXpX+
	lxGrZBFdFThx/4FVU+Vxx1eRvjvV/344LylZiNPpnmWFrQbth9kJBy89ixzJfzzF4A3L+k9hosFim
	3XpkxEKDyGa9yuj8OoqPPgpYEqSlMen9aBdpgqXt9boJ8En8fUfJCX+UX2JpnK7gFY5MqO6RBJ5t2
	gp3bYBMIdMGf0sNu1+bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFI-0000000An8T-0Vyp;
	Tue, 15 Dec 2026 14:11:12 +0000
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF4-0000000Amtq-0h2L
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:59 +0000
Received: by mail-lf1-x131.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso605285e87.2
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343856; x=1797948656; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/nQXKAy4Plw/mIp3XKlJaOnK7x/M3XBK+n+MnoDxcM=;
        b=rmfgiAsLhDFfXujyAADLrJBcSCXhLFpMbGrI+PR9fKLRnw6yYiL3dxOSkdrJuPt2Tu
         Kv4OONapLfgM3q41aPk2NugVtxQTf/5nj6QmTp6gST3+P/buFue36aF5nwaPKBjd2BJn
         eqVMF7meYkcRVDdSl35leCbqpix1W7CZ0YTdoCia1uhuVycMVkBFWCB8FSmeg4DbUrqy
         na/KynMZheQF6My/QbcPI8GNMNEUAQDEtgvM920c0C1fnSwenuPhknw1Uf3XNPCthjVV
         hs0glQnHoCARtbhRed+VNgKNhU1J1BZcR6tS7sIO/uPvOSIROvU5ft2y45A4kGHiK8fK
         o2uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343856; x=1797948656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/nQXKAy4Plw/mIp3XKlJaOnK7x/M3XBK+n+MnoDxcM=;
        b=Pp1KAxB28kWyKyetG6bxfkoZbCTfz0V5IKDWvBKR1aLjG2Q6N2mjrKcnYclSlayrXu
         T4HNE1OynrYA/eQTpHNwItb5Wi7KlRNfN7BPslavmpnqihv3T7WZ0Yf0KJnGBnNptLii
         1q9gqqEp+6SLCtIBZy1wO4E/P5ar+8YU1aP1KYAKtEjtaxYwkCPPpwabPK4PsTOF8DHc
         rT3L7bl3LGnz4I0RFCKomST7Y6EB3+Tw3kex/vY/PsPsB3JtppCnQGJnMvpnuZgcooO3
         NXkOg+GN6RYXrvyV6o2q2KxXzGdPxgJYvkwP5j0e7MtlAzAiWeVOWm1Ag3KQv0VUVReX
         smwQ==
X-Gm-Message-State: AB4q+uGw1P+juGsp3082e0Xt0g5IzLZ8XT/LAS2uCi0d5ijhXee1LSqW
	GgpXE7QIN7F4zqIjlthqoxPBQzHXQVMf3L1IwOBhVUplNqWSxo2TDoY00o0hHL6C
X-Gm-Gg: AZFdTZfcMVkn4KphVsFa9E+zzTkvsS0m4HR/tM9p67bxvCt6ANv8K1JTxWUjkClmLZ5
	YBDohmd6QqALJBNc9DacCNjOI2LBKrXnuX1QZa4dHwh8iV7ywy1m6BIMpQ525eZ7Ksh6HVCIX4B
	lDwtX6eP01Yqcl+piCU8mMO/Ut052samvJ3P10di+0n4GQMJ3cEgVfXXEH1UGG6b5tU7j4r5yVl
	4StwjD+LMm0p/OUDKTlWKI1yyzL6Cbvq0i1Y3W/cvv5sqF6V/CG8AuIqR6JYCTA4oz33Ge+rhqJ
	PZAr06LKAP3U7gJ2sUA3qL3rK5Kct2sxSeWnkYHxZjRkNhW2q/WdEVwQjZMA0oLYqkV4Xy46dRv
	vL8V1Ne28fLGxO/CxPyXnvWnRvyNArVps7yw3qCFdACFXLhEcDwUu+J7LWOLIhtcywT7Irn1uc0
	o5sRj1wGzeGc+1aqeusZatGJwwC4U7aC6c5xUw1YTH1KEBQkZWXLtIlxQMG3oo5dGMsa7z3dzFH
	BwqYIuSyyjDbJYh3S+pVzDuUd83FwbTm9f28lBiGSQ9XJzgD0UhmNhGY2iZOuRy4/wZT00s/CdG
	lmVaF57nM/aFleRnKhUyGrdilJ+KeM7WaKLkjmow2z1g25Ua1rkb/+Sp8o3Q3SjFLG1YVceEhdU
	gkcrJQ4o720Yj7KYmPs0GXb2To/ASOv7HveitKg==
X-Received: by 2002:a05:6512:683:b0:5c3:9c93:6286 with SMTP id 2adb3069b0e04-5c53f097092mr913878e87.51.1797343855748;
        Tue, 15 Dec 2026 06:10:55 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:55 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 13/17] ARM: rockchip: dmc: remove the leftover RK3399 support
Date: Tue, 15 Dec 2026 17:10:32 +0300
Message-ID: <20261215141036.2225194-14-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061058_299409_257E9103 
X-CRM114-Status: GOOD (  15.20  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  RK3399 support was removed in 045dc2101a ("ARM: rockchip:
   Remove support for RK3399"), but the DMC driver kept its match data, its ram_sizes()
    helper and the RK3399 PMUGRF register offsets. The remaining users of RK3399_INT_REG_START
    are the RK3562/RK3568/RK3588 entries, which share 0xf0000000, so give the
    constant a neutral name instead of dropping it. 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:131 listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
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
X-Rspamd-Queue-Id: 950702021DB
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::131:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: zmoz5dxaieok54xjfpnwc8kypj6hswxg

RK3399 support was removed in 045dc2101a ("ARM: rockchip: Remove
support for RK3399"), but the DMC driver kept its match data, its
ram_sizes() helper and the RK3399 PMUGRF register offsets.

The remaining users of RK3399_INT_REG_START are the RK3562/RK3568/RK3588
entries, which share 0xf0000000, so give the constant a neutral name
instead of dropping it.

No functional change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/mach-rockchip/dmc.c | 39 ++++--------------------------------
 include/mach/rockchip/atf.h  |  3 ---
 include/mach/rockchip/dmc.h  |  1 -
 3 files changed, 4 insertions(+), 39 deletions(-)

diff --git a/arch/arm/mach-rockchip/dmc.c b/arch/arm/mach-rockchip/dmc.c
index 0b977b4593..3c630b4955 100644
--- a/arch/arm/mach-rockchip/dmc.c
+++ b/arch/arm/mach-rockchip/dmc.c
@@ -15,14 +15,10 @@
 #include <mfd/syscon.h>
 #include <mach/rockchip/dmc.h>
 #include <mach/rockchip/atf.h>
-#include <mach/rockchip/rk3399-regs.h>
 #include <mach/rockchip/rk3562-regs.h>
 #include <mach/rockchip/rk3568-regs.h>
 #include <mach/rockchip/rk3576-regs.h>
 
-#define RK3399_PMUGRF_OS_REG2		0x308
-#define RK3399_PMUGRF_OS_REG3		0x30C
-
 #define RK3562_PMUGRF_OS_REG2           0x208
 #define RK3562_PMUGRF_OS_REG3           0x20c
 
@@ -32,11 +28,11 @@
 #define RK3576_PMUGRF_OS_REG2           0x208
 #define RK3576_PMUGRF_OS_REG3           0x20c
 
-#define RK3399_INT_REG_START		0xf0000000
-#define RK3562_INT_REG_START		RK3399_INT_REG_START
-#define RK3568_INT_REG_START		RK3399_INT_REG_START
+#define ROCKCHIP_INT_REG_START		0xf0000000
+#define RK3562_INT_REG_START		ROCKCHIP_INT_REG_START
+#define RK3568_INT_REG_START		ROCKCHIP_INT_REG_START
 #define RK3576_INT_REG_START		0x10000000
-#define RK3588_INT_REG_START		RK3399_INT_REG_START
+#define RK3588_INT_REG_START		ROCKCHIP_INT_REG_START
 
 /* RK3588 has two known memory gaps when using 16+ GiB DRAM */
 #define DRAM_GAP1_START         0x3fc000000
@@ -189,22 +185,6 @@ static size_t rockchip_ram(phys_addr_t membase, resource_size_t memsize,
 	return i;
 }
 
-size_t rk3399_ram_sizes(phys_addr_t *base, resource_size_t *size, size_t n)
-{
-	void __iomem *pmugrf = IOMEM(RK3399_PMUGRF_BASE);
-	u32 sys_reg2, sys_reg3;
-	resource_size_t memsize;
-
-	sys_reg2 = readl(pmugrf + RK3399_PMUGRF_OS_REG2);
-	sys_reg3 = readl(pmugrf + RK3399_PMUGRF_OS_REG3);
-
-	memsize = rockchip_sdram_size(sys_reg2, sys_reg3);
-
-	pr_debug("%s() = %llu\n", __func__, (u64)size);
-
-	return rockchip_ram(RK3399_DRAM_START, memsize, RK3399_INT_REG_START, base, size, n);
-}
-
 size_t rk3562_ram_sizes(phys_addr_t *base, resource_size_t *size, size_t n)
 {
 	void __iomem *pmugrf = IOMEM(RK3562_PMUGRF_BASE);
@@ -331,13 +311,6 @@ static int rockchip_dmc_probe(struct device *dev)
 	return 0;
 }
 
-static const struct rockchip_dmc_drvdata rk3399_drvdata = {
-	.os_reg2 = RK3399_PMUGRF_OS_REG2,
-	.os_reg3 = RK3399_PMUGRF_OS_REG3,
-	.internal_registers_start = RK3399_INT_REG_START,
-	.membase = RK3399_DRAM_START,
-};
-
 static const struct rockchip_dmc_drvdata rk3562_drvdata = {
 	.os_reg2 = RK3562_PMUGRF_OS_REG2,
 	.os_reg3 = RK3562_PMUGRF_OS_REG3,
@@ -369,10 +342,6 @@ static const struct rockchip_dmc_drvdata rk3588_drvdata = {
 };
 
 static struct of_device_id rockchip_dmc_dt_ids[] = {
-	{
-		.compatible = "rockchip,rk3399-dmc",
-		.data = &rk3399_drvdata,
-	},
 	{
 		.compatible = "rockchip,rk3562-dmc",
 		.data = &rk3562_drvdata,
diff --git a/include/mach/rockchip/atf.h b/include/mach/rockchip/atf.h
index c2daaa662c..126a5a9bd0 100644
--- a/include/mach/rockchip/atf.h
+++ b/include/mach/rockchip/atf.h
@@ -6,7 +6,6 @@
 /* The first 10MiB of DRAM are used by the TF-A */
 #define ROCKCHIP_DRAM_TFA_CARVE_OUT	0xa00000
 
-#define RK3399_DRAM_START		0x0
 #define RK3562_DRAM_START		0x0
 #define RK3568_DRAM_START		0x0
 #define RK3576_DRAM_START		0x40000000
@@ -21,7 +20,6 @@
  *
  * The values are taken from rkbin/RKTRUST/RK3*.ini: [BL32_OPTION] ADDR
  */
-#define RK3399_OPTEE_LOAD_ADDRESS	0x8400000
 #define RK3562_OPTEE_LOAD_ADDRESS	0x8400000
 #define RK3568_OPTEE_LOAD_ADDRESS	0x8400000
 #define RK3576_OPTEE_LOAD_ADDRESS	0x8400000
@@ -38,7 +36,6 @@
  * board lowlevel code should relocate barebox here. This is where
  * OP-TEE jumps to after initialization.
  */
-#define RK3399_BAREBOX_LOAD_ADDRESS	(RK3399_DRAM_START + ROCKCHIP_DRAM_TFA_CARVE_OUT + 1024*1024)
 #define RK3562_BAREBOX_LOAD_ADDRESS	(RK3562_DRAM_START + ROCKCHIP_DRAM_TFA_CARVE_OUT + 1024*1024)
 #define RK3568_BAREBOX_LOAD_ADDRESS	(RK3568_DRAM_START + ROCKCHIP_DRAM_TFA_CARVE_OUT + 1024*1024)
 #define RK3576_BAREBOX_LOAD_ADDRESS	(RK3576_DRAM_START + ROCKCHIP_DRAM_TFA_CARVE_OUT + 1024*1024)
diff --git a/include/mach/rockchip/dmc.h b/include/mach/rockchip/dmc.h
index d1dde1cc65..46c9627fda 100644
--- a/include/mach/rockchip/dmc.h
+++ b/include/mach/rockchip/dmc.h
@@ -85,7 +85,6 @@ enum {
 
 #define ROCKCHIP_MAX_DRAM_RESOURCES	4
 
-size_t rk3399_ram_sizes(phys_addr_t *base, resource_size_t *size, size_t n);
 size_t rk3562_ram_sizes(phys_addr_t *base, resource_size_t *size, size_t n);
 size_t rk3568_ram_sizes(phys_addr_t *base, resource_size_t *size, size_t n);
 size_t rk3576_ram_sizes(phys_addr_t *base, resource_size_t *size, size_t n);


