Delivery-date: Tue, 15 Dec 2026 15:13:15 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTHH-002Ewh-09
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:13:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7EC55205C85
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:13:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=I1y1ZmRL;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fBZCVd39;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797343994;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Oky7LKxM4FUnBIIG4bJQYmpclakPTQf/yzPYfooHIHU=;
	b=SzxJCVGe+wjbrPT/duQonw19VaCKCyUPamF22aOz/RAzzlN/O+AjGG+kjLuzHJXY5oJFLc
	iGJuw2wGuoZiaB1gwSBRCtbQSLJgHszA8NfmeQMgCfFwrJ4V8kZHZbG0NdvH2N1rxzpWwS
	cuQgnRhl64EbhCuXC04sJaFUbrmaZdE14+H3viS4yPM+1RFYW51AAJ/Hhs/7VTlB36l6vH
	thh0AhFuwnnajKmqDrFslIxHsxsU3JAbsOStg2MSDrewcCKMWJTzX5mvXQhvZpTybT54vE
	vwFJneiOgGRC5lB5g/9LLNjSVv6xs5lbWh27vZyCYqpSoccJLABx5wemYYxA7A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=I1y1ZmRL;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fBZCVd39;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797343994; a=rsa-sha256;
	cv=none;
	b=XJgOS3HXNW4lNEQrBXc1O8mD8MjBsfjnZVAx/R34aJhvhi0ynwjt0BrOmtfSAdWOslyg+h
	10BimCyurGyKCUEjk3Hzo0E1VwDtOrxLNwSgnStq7F4LiIzQPWHoMAYVopbLDgPkC+ksCU
	IXk6kbcEgL/hJoSnDNmrtWia34E3tflUuoRf+XRW7nVDG1JNrddiPtBGYVHe/03w9hLVaw
	SYq5JBR1NYzsFoE7Wvmk3cSB1yGj8UQhVL3J2SIO1BQOqouQxByMX212iDvEYZBJ41ZRNM
	22ku/nB+RN3RdHkjc8rO98V+sraaThBvkkOXtB/4PHDK0OOAT2l4RVUUpOTQIw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Oky7LKxM4FUnBIIG4bJQYmpclakPTQf/yzPYfooHIHU=; b=I1y1ZmRLIAoCja
	vOsfAtfNjzQ1OIrc5y4D1Gq3sopaQpc4ZelS2mZyZEdP+HBJA2Glv0SQkscmIdO3x7pffoeYXd8Iu
	+tDsx4DMZpCtKi15UhrTEEBpGK/hNbjI7pri3D0NaSrjpMzxOMwsA54PIHVu8gaPkDV++vpzMIjiw
	TTbiU1spVvb6EwjtAWf89pd7OC4aCVGF6LcYPAkL7kni6ZN3vpDvi4Ua8mxwFbSOfjozyP1DG5GEG
	4agm/xtHhNnCWmwEyVh7Li5/zINs8HkROpk2gTK1V99PKd1Ebx027Ek4LFxlRwnY75BLMHGAmbn+7
	9xQeT6xhAKrUB0mmjNMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFI-0000000An9Z-2MTB;
	Tue, 15 Dec 2026 14:11:12 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF5-0000000Amwk-479W
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:11:03 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3b023d545d6so7076311fa.3
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343858; x=1797948658; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oky7LKxM4FUnBIIG4bJQYmpclakPTQf/yzPYfooHIHU=;
        b=fBZCVd39pGQxZnUBRt265TKqLlbCiiikztS1rIBKyq4dY6iQ3wGdDxqSV3ddanht9a
         aV6jvAJhXVDu9r0wzaE4xztsThK517G8Z3sXp7bOX9kSzfCxgrDyoZZlFMFkYUaiq6ok
         E+Nt9hOPiS7XoF1qLGDULTdduQVxf+yFAPeQVHZodOQaXpNl4VXzAWVa24tdOzEnkCSQ
         YQJ7WSF0iPgwdOi+cmyKQvFA9/dM4xRfsa6YYKjbtt6eBzmBkOISHhnOEcSP1P2d69Ik
         SojP2CXMPAmUFNZkmKAmNYGdi3T3suoiA7YcNkA5eW5BGDLJbiSpq4fAXE06BjmREH8N
         iYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343858; x=1797948658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oky7LKxM4FUnBIIG4bJQYmpclakPTQf/yzPYfooHIHU=;
        b=HQi3v0g2aY7QT6A/pJMH0KvIhyhzFKvlk6K9UUrhwVz3SSK7+Dg88l4XcA9Y0tWa5T
         4+bmRZVsRD+Vm2lme2/rAicObliO5ti7R8J+PtmxOnOnk4NSR+NLtEjdny8jJn+B9L10
         a+CbB4AmyO7dMOzz88N0DYl/sVta45xS7e+rbI92jVAhizDxWoMBITOaF2o5UvR5Ih/g
         E9gd9IpaqayHa+0wS7jcxlAKChjmULN77ur/jHTy4TRfoiwJKurp6OQNf0imlvpHin5U
         RIa2nDpMk9FhV1v+ruXFt/MCgIfwzG+joICRsCf0LlgmlQUJn+RIBq3AyIBKKci2H2Ob
         udug==
X-Gm-Message-State: AB4q+uFTwIUZZr9HLfzpH4sAyoO6FENUfkme+Gil8SF5R0sHhiLVaN6K
	OmHplTaLgP/I3n5XfxhWZPqUZTxtR0iNrFhZOL0WYikho+7BLG/BUIKwzq5BK8by
X-Gm-Gg: AZFdTZfyb7FN17Ijzwe3+jkj58bsDhC1tCJDxzIwT+BQSqGKKTt/pg+JWUKxyxSbXUX
	qIVKYhHCqgCvJhqm4KaT55eKVsu8KLtOE9kjNMPlhz/ZHMo84fE5u4Z8+6GKA9Sb+XcLeyaxmPC
	jYjRHHrsX3lDSD/2X0UedLXii+6mwhCHP/q6LlCgrmCBgkWw5///kaa5+pknXMlvVC0BrwkUb2p
	rhb2LIPi/GZT1qRrgEDtz9VZbegJbu2/igZD1wALh3V5ieNNUM5oocJcMEPFpG+76IvLGrG1UUg
	Vv7mlLRlCRKyeNPPzIG+uu4ZPl6WwIP6iBGOp36yMPOZt7IBm1tAFGiJUUJnzpVJ027TsD279QZ
	pnXYb28epPpZXUZAM3fui4xW/CNJGKMslsKoL+ATXXTb1PUSQp3s3reUo8Wjv1GYN4sCNJ5dZSC
	pby5MMDUklljElQvS3JcdHPqG1CCdeLZ8XOka9BU+7yAEON9ukD1RYrh+dvSVtaUU6tDWyb97aV
	2M7nf9Z3zAzSF5Oo9vMRMI4/IS7SWL7hKTMuS5PP967zC6sRsTGe3rAncwM+aVuXSSbBqjK5ikI
	BpNfyN7yA/n+cfUJ1cdG6Ffk8VH358VjkMCAZ83zZaXefgZy+czs+GjELBlzCmdb0omPgpUWJQk
	hJpIRBriAoLgAfb8urc3hHAGkMtliGpq7s/+w
X-Received: by 2002:a05:6512:2348:b0:5c3:a7d4:3ad with SMTP id 2adb3069b0e04-5c51897d9f5mr2860313e87.57.1797343857759;
        Tue, 15 Dec 2026 06:10:57 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:57 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 15/17] clk: rockchip: drop the unreachable RK3399 PLL support
Date: Tue, 15 Dec 2026 17:10:34 +0300
Message-ID: <20261215141036.2225194-16-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061101_573860_19DF458F 
X-CRM114-Status: GOOD (  17.01  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  No clk-rk*.c driver instantiates a PLL with pll_rk3399, so
    the whole RK3399 PLL implementation is unreachable: nothing ever selects
   the rockchip_rk3399_pll_clk_ops or the _norate_ops variant. RK3399 b [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:230 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Queue-Id: 7EC55205C85
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::230:received];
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
X-Stat-Signature: n7cgxxndobizjoaw47an7kwr4zbb5u35

No clk-rk*.c driver instantiates a PLL with pll_rk3399, so the whole
RK3399 PLL implementation is unreachable: nothing ever selects the
rockchip_rk3399_pll_clk_ops or the _norate_ops variant.  RK3399 board
support does not exist in the tree either, only the upstream device
trees in dts/src/.

Remove the unused implementation along with the pll_rk3399 enum value.
The RK3399 register layout macros in clk.h go as well, they have no
user.

While here, replace the RK3399_PLLCON() users in the RK3588 PLL code
with RK3588_PLLCON(), which is already defined and expands identically,
and fix the stale "for RK3036/RK3399" comment.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/clk/rockchip/clk-pll.c | 278 +--------------------------------
 drivers/clk/rockchip/clk.h     |  23 +--
 2 files changed, 4 insertions(+), 297 deletions(-)

diff --git a/drivers/clk/rockchip/clk-pll.c b/drivers/clk/rockchip/clk-pll.c
index 77012f795e..de3daf3642 100644
--- a/drivers/clk/rockchip/clk-pll.c
+++ b/drivers/clk/rockchip/clk-pll.c
@@ -580,271 +580,6 @@ static const struct clk_ops rockchip_rk3066_pll_clk_ops = {
 	.init = rockchip_rk3066_pll_init,
 };
 
-/*
- * PLL used in RK3399
- */
-
-#define RK3399_PLLCON(i)			(i * 0x4)
-#define RK3399_PLLCON0_FBDIV_MASK		0xfff
-#define RK3399_PLLCON0_FBDIV_SHIFT		0
-#define RK3399_PLLCON1_REFDIV_MASK		0x3f
-#define RK3399_PLLCON1_REFDIV_SHIFT		0
-#define RK3399_PLLCON1_POSTDIV1_MASK		0x7
-#define RK3399_PLLCON1_POSTDIV1_SHIFT		8
-#define RK3399_PLLCON1_POSTDIV2_MASK		0x7
-#define RK3399_PLLCON1_POSTDIV2_SHIFT		12
-#define RK3399_PLLCON2_FRAC_MASK		0xffffff
-#define RK3399_PLLCON2_FRAC_SHIFT		0
-#define RK3399_PLLCON2_LOCK_STATUS		BIT(31)
-#define RK3399_PLLCON3_PWRDOWN			BIT(0)
-#define RK3399_PLLCON3_DSMPD_MASK		0x1
-#define RK3399_PLLCON3_DSMPD_SHIFT		3
-
-static int rockchip_rk3399_pll_wait_lock(struct rockchip_clk_pll *pll)
-{
-	u32 pllcon;
-	int ret;
-
-	/*
-	 * Lock time typical 250, max 500 input clock cycles @24MHz
-	 * So define a very safe maximum of 1000us, meaning 24000 cycles.
-	 */
-	ret = readl_relaxed_poll_timeout(pll->reg_base + RK3399_PLLCON(2),
-					 pllcon,
-					 pllcon & RK3399_PLLCON2_LOCK_STATUS,
-					 1000);
-	if (ret)
-		pr_err("%s: timeout waiting for pll to lock\n", __func__);
-
-	return ret;
-}
-
-static void rockchip_rk3399_pll_get_params(struct rockchip_clk_pll *pll,
-					struct rockchip_pll_rate_table *rate)
-{
-	u32 pllcon;
-
-	pllcon = readl_relaxed(pll->reg_base + RK3399_PLLCON(0));
-	rate->fbdiv = ((pllcon >> RK3399_PLLCON0_FBDIV_SHIFT)
-				& RK3399_PLLCON0_FBDIV_MASK);
-
-	pllcon = readl_relaxed(pll->reg_base + RK3399_PLLCON(1));
-	rate->refdiv = ((pllcon >> RK3399_PLLCON1_REFDIV_SHIFT)
-				& RK3399_PLLCON1_REFDIV_MASK);
-	rate->postdiv1 = ((pllcon >> RK3399_PLLCON1_POSTDIV1_SHIFT)
-				& RK3399_PLLCON1_POSTDIV1_MASK);
-	rate->postdiv2 = ((pllcon >> RK3399_PLLCON1_POSTDIV2_SHIFT)
-				& RK3399_PLLCON1_POSTDIV2_MASK);
-
-	pllcon = readl_relaxed(pll->reg_base + RK3399_PLLCON(2));
-	rate->frac = ((pllcon >> RK3399_PLLCON2_FRAC_SHIFT)
-				& RK3399_PLLCON2_FRAC_MASK);
-
-	pllcon = readl_relaxed(pll->reg_base + RK3399_PLLCON(3));
-	rate->dsmpd = ((pllcon >> RK3399_PLLCON3_DSMPD_SHIFT)
-				& RK3399_PLLCON3_DSMPD_MASK);
-}
-
-static unsigned long rockchip_rk3399_pll_recalc_rate(struct clk_hw *hw,
-						     unsigned long prate)
-{
-	struct rockchip_clk_pll *pll = to_rockchip_clk_pll(hw);
-	struct rockchip_pll_rate_table cur;
-	u64 rate64 = prate;
-
-	rockchip_rk3399_pll_get_params(pll, &cur);
-
-	rate64 *= cur.fbdiv;
-	do_div(rate64, cur.refdiv);
-
-	if (cur.dsmpd == 0) {
-		/* fractional mode */
-		u64 frac_rate64 = prate * cur.frac;
-
-		do_div(frac_rate64, cur.refdiv);
-		rate64 += frac_rate64 >> 24;
-	}
-
-	do_div(rate64, cur.postdiv1);
-	do_div(rate64, cur.postdiv2);
-
-	return (unsigned long)rate64;
-}
-
-static int rockchip_rk3399_pll_set_params(struct rockchip_clk_pll *pll,
-				const struct rockchip_pll_rate_table *rate)
-{
-	const struct clk_ops *pll_mux_ops = pll->pll_mux_ops;
-	struct clk_mux *pll_mux = &pll->pll_mux;
-	struct rockchip_pll_rate_table cur;
-	u32 pllcon;
-	int rate_change_remuxed = 0;
-	int cur_parent;
-	int ret;
-
-	pr_debug("%s: rate settings for %lu fbdiv: %d, postdiv1: %d, refdiv: %d, postdiv2: %d, dsmpd: %d, frac: %d\n",
-		__func__, rate->rate, rate->fbdiv, rate->postdiv1, rate->refdiv,
-		rate->postdiv2, rate->dsmpd, rate->frac);
-
-	rockchip_rk3399_pll_get_params(pll, &cur);
-	cur.rate = 0;
-
-	cur_parent = pll_mux_ops->get_parent(&pll_mux->hw);
-	if (cur_parent == PLL_MODE_NORM) {
-		pll_mux_ops->set_parent(&pll_mux->hw, PLL_MODE_SLOW);
-		rate_change_remuxed = 1;
-	}
-
-	/* update pll values */
-	writel_relaxed(HIWORD_UPDATE(rate->fbdiv, RK3399_PLLCON0_FBDIV_MASK,
-						  RK3399_PLLCON0_FBDIV_SHIFT),
-		       pll->reg_base + RK3399_PLLCON(0));
-
-	writel_relaxed(HIWORD_UPDATE(rate->refdiv, RK3399_PLLCON1_REFDIV_MASK,
-						   RK3399_PLLCON1_REFDIV_SHIFT) |
-		       HIWORD_UPDATE(rate->postdiv1, RK3399_PLLCON1_POSTDIV1_MASK,
-						     RK3399_PLLCON1_POSTDIV1_SHIFT) |
-		       HIWORD_UPDATE(rate->postdiv2, RK3399_PLLCON1_POSTDIV2_MASK,
-						     RK3399_PLLCON1_POSTDIV2_SHIFT),
-		       pll->reg_base + RK3399_PLLCON(1));
-
-	/* xPLL CON2 is not HIWORD_MASK */
-	pllcon = readl_relaxed(pll->reg_base + RK3399_PLLCON(2));
-	pllcon &= ~(RK3399_PLLCON2_FRAC_MASK << RK3399_PLLCON2_FRAC_SHIFT);
-	pllcon |= rate->frac << RK3399_PLLCON2_FRAC_SHIFT;
-	writel_relaxed(pllcon, pll->reg_base + RK3399_PLLCON(2));
-
-	writel_relaxed(HIWORD_UPDATE(rate->dsmpd, RK3399_PLLCON3_DSMPD_MASK,
-					    RK3399_PLLCON3_DSMPD_SHIFT),
-		       pll->reg_base + RK3399_PLLCON(3));
-
-	/* wait for the pll to lock */
-	ret = rockchip_rk3399_pll_wait_lock(pll);
-	if (ret) {
-		pr_warn("%s: pll update unsuccessful, trying to restore old params\n",
-			__func__);
-		rockchip_rk3399_pll_set_params(pll, &cur);
-	}
-
-	if (rate_change_remuxed)
-		pll_mux_ops->set_parent(&pll_mux->hw, PLL_MODE_NORM);
-
-	return ret;
-}
-
-static int rockchip_rk3399_pll_set_rate(struct clk_hw *hw, unsigned long drate,
-					unsigned long prate)
-{
-	struct rockchip_clk_pll *pll = to_rockchip_clk_pll(hw);
-	const struct rockchip_pll_rate_table *rate;
-
-	pr_debug("%s: changing %s to %lu with a parent rate of %lu\n",
-		 __func__, clk_hw_get_name(hw), drate, prate);
-
-	/* Get required rate settings from table */
-	rate = rockchip_get_pll_settings(pll, drate);
-	if (!rate) {
-		pr_err("%s: Invalid rate : %lu for pll clk %s\n", __func__,
-			drate, clk_hw_get_name(hw));
-		return -EINVAL;
-	}
-
-	return rockchip_rk3399_pll_set_params(pll, rate);
-}
-
-static int rockchip_rk3399_pll_enable(struct clk_hw *hw)
-{
-	struct rockchip_clk_pll *pll = to_rockchip_clk_pll(hw);
-
-	writel(HIWORD_UPDATE(0, RK3399_PLLCON3_PWRDOWN, 0),
-	       pll->reg_base + RK3399_PLLCON(3));
-	rockchip_rk3399_pll_wait_lock(pll);
-
-	return 0;
-}
-
-static void rockchip_rk3399_pll_disable(struct clk_hw *hw)
-{
-	struct rockchip_clk_pll *pll = to_rockchip_clk_pll(hw);
-
-	writel(HIWORD_UPDATE(RK3399_PLLCON3_PWRDOWN,
-			     RK3399_PLLCON3_PWRDOWN, 0),
-	       pll->reg_base + RK3399_PLLCON(3));
-}
-
-static int rockchip_rk3399_pll_is_enabled(struct clk_hw *hw)
-{
-	struct rockchip_clk_pll *pll = to_rockchip_clk_pll(hw);
-	u32 pllcon = readl(pll->reg_base + RK3399_PLLCON(3));
-
-	return !(pllcon & RK3399_PLLCON3_PWRDOWN);
-}
-
-static int rockchip_rk3399_pll_init(struct clk_hw *hw)
-{
-	struct rockchip_clk_pll *pll = to_rockchip_clk_pll(hw);
-	const struct rockchip_pll_rate_table *rate;
-	struct rockchip_pll_rate_table cur;
-	unsigned long drate;
-
-	if (!(pll->flags & ROCKCHIP_PLL_SYNC_RATE))
-		return 0;
-
-	drate = clk_hw_get_rate(hw);
-	rate = rockchip_get_pll_settings(pll, drate);
-
-	/* when no rate setting for the current rate, rely on clk_set_rate */
-	if (!rate)
-		return 0;
-
-	rockchip_rk3399_pll_get_params(pll, &cur);
-
-	pr_debug("%s: pll %s@%lu: Hz\n", __func__, clk_hw_get_name(hw),
-		 drate);
-	pr_debug("old - fbdiv: %d, postdiv1: %d, refdiv: %d, postdiv2: %d, dsmpd: %d, frac: %d\n",
-		 cur.fbdiv, cur.postdiv1, cur.refdiv, cur.postdiv2,
-		 cur.dsmpd, cur.frac);
-	pr_debug("new - fbdiv: %d, postdiv1: %d, refdiv: %d, postdiv2: %d, dsmpd: %d, frac: %d\n",
-		 rate->fbdiv, rate->postdiv1, rate->refdiv, rate->postdiv2,
-		 rate->dsmpd, rate->frac);
-
-	if (rate->fbdiv != cur.fbdiv || rate->postdiv1 != cur.postdiv1 ||
-		rate->refdiv != cur.refdiv || rate->postdiv2 != cur.postdiv2 ||
-		rate->dsmpd != cur.dsmpd ||
-		(!cur.dsmpd && (rate->frac != cur.frac))) {
-		struct clk *parent = clk_get_parent(clk_hw_to_clk(hw));
-
-		if (!parent) {
-			pr_warn("%s: parent of %s not available\n",
-				__func__, clk_hw_get_name(hw));
-			return 0;
-		}
-
-		pr_debug("%s: pll %s: rate params do not match rate table, adjusting\n",
-			 __func__, clk_hw_get_name(hw));
-		rockchip_rk3399_pll_set_params(pll, rate);
-	}
-
-	return 0;
-}
-
-static const struct clk_ops rockchip_rk3399_pll_clk_norate_ops = {
-	.recalc_rate = rockchip_rk3399_pll_recalc_rate,
-	.enable = rockchip_rk3399_pll_enable,
-	.disable = rockchip_rk3399_pll_disable,
-	.is_enabled = rockchip_rk3399_pll_is_enabled,
-};
-
-static const struct clk_ops rockchip_rk3399_pll_clk_ops = {
-	.recalc_rate = rockchip_rk3399_pll_recalc_rate,
-	.determine_rate = rockchip_pll_determine_rate,
-	.set_rate = rockchip_rk3399_pll_set_rate,
-	.enable = rockchip_rk3399_pll_enable,
-	.disable = rockchip_rk3399_pll_disable,
-	.is_enabled = rockchip_rk3399_pll_is_enabled,
-	.init = rockchip_rk3399_pll_init,
-};
-
 /*
  * PLL used in RK3588
  */
@@ -972,14 +707,14 @@ static int rockchip_rk3588_pll_set_params(struct rockchip_clk_pll *pll,
 
 	/* update pll values */
 	writel_relaxed(HIWORD_UPDATE(rate->m, RK3588_PLLCON0_M_MASK, RK3588_PLLCON0_M_SHIFT),
-		       pll->reg_base + RK3399_PLLCON(0));
+		       pll->reg_base + RK3588_PLLCON(0));
 
 	writel_relaxed(HIWORD_UPDATE(rate->p, RK3588_PLLCON1_P_MASK, RK3588_PLLCON1_P_SHIFT) |
 		       HIWORD_UPDATE(rate->s, RK3588_PLLCON1_S_MASK, RK3588_PLLCON1_S_SHIFT),
-		       pll->reg_base + RK3399_PLLCON(1));
+		       pll->reg_base + RK3588_PLLCON(1));
 
 	writel_relaxed(HIWORD_UPDATE(rate->k, RK3588_PLLCON2_K_MASK, RK3588_PLLCON2_K_SHIFT),
-		       pll->reg_base + RK3399_PLLCON(2));
+		       pll->reg_base + RK3588_PLLCON(2));
 
 	/* set pll power up */
 	writel(HIWORD_UPDATE(0, RK3588_PLLCON1_PWRDOWN, 0),
@@ -1121,7 +856,6 @@ struct clk *rockchip_clk_register_pll(struct rockchip_clk_provider *ctx,
 	if (pll_type == pll_rk3036 ||
 	    pll_type == pll_rk3066 ||
 	    pll_type == pll_rk3328 ||
-	    pll_type == pll_rk3399 ||
 	    pll_type == pll_rk3588 ||
 	    pll_type == pll_rk3588_core)
 		pll_mux->flags |= CLK_MUX_HIWORD_MASK;
@@ -1186,12 +920,6 @@ struct clk *rockchip_clk_register_pll(struct rockchip_clk_provider *ctx,
 		else
 			init.ops = &rockchip_rk3066_pll_clk_ops;
 		break;
-	case pll_rk3399:
-		if (!pll->rate_table)
-			init.ops = &rockchip_rk3399_pll_clk_norate_ops;
-		else
-			init.ops = &rockchip_rk3399_pll_clk_ops;
-		break;
 	case pll_rk3588:
 	case pll_rk3588_core:
 	case pll_rk3588_ddr:
diff --git a/drivers/clk/rockchip/clk.h b/drivers/clk/rockchip/clk.h
index d0e4870acb..1026ce4409 100644
--- a/drivers/clk/rockchip/clk.h
+++ b/drivers/clk/rockchip/clk.h
@@ -255,26 +255,6 @@ struct clk;
 #define RK3368_EMMC_CON0		0x418
 #define RK3368_EMMC_CON1		0x41c
 
-#define RK3399_PLL_CON(x)		RK2928_PLL_CON(x)
-#define RK3399_CLKSEL_CON(x)		((x) * 0x4 + 0x100)
-#define RK3399_CLKGATE_CON(x)		((x) * 0x4 + 0x300)
-#define RK3399_SOFTRST_CON(x)		((x) * 0x4 + 0x400)
-#define RK3399_GLB_SRST_FST		0x500
-#define RK3399_GLB_SRST_SND		0x504
-#define RK3399_GLB_CNT_TH		0x508
-#define RK3399_MISC_CON			0x50c
-#define RK3399_RST_CON			0x510
-#define RK3399_RST_ST			0x514
-#define RK3399_SDMMC_CON0		0x580
-#define RK3399_SDMMC_CON1		0x584
-#define RK3399_SDIO_CON0		0x588
-#define RK3399_SDIO_CON1		0x58c
-
-#define RK3399_PMU_PLL_CON(x)		RK2928_PLL_CON(x)
-#define RK3399_PMU_CLKSEL_CON(x)	((x) * 0x4 + 0x80)
-#define RK3399_PMU_CLKGATE_CON(x)	((x) * 0x4 + 0x100)
-#define RK3399_PMU_SOFTRST_CON(x)	((x) * 0x4 + 0x110)
-
 #define RK3506_PMU_CRU_BASE		0x10000
 #define RK3506_PLL_CON(x)		((x) * 0x4 + RK3506_PMU_CRU_BASE)
 #define RK3506_CLKSEL_CON(x)		((x) * 0x4 + 0x300)
@@ -478,7 +458,6 @@ enum rockchip_pll_type {
 	pll_rk3036,
 	pll_rk3066,
 	pll_rk3328,
-	pll_rk3399,
 	pll_rk3588,
 	pll_rk3588_core,
 	pll_rk3588_ddr,
@@ -579,7 +558,7 @@ struct rockchip_pll_rate_table {
 			unsigned int nb;
 		};
 		struct {
-			/* for RK3036/RK3399 */
+			/* for RK3036 */
 			unsigned int fbdiv;
 			unsigned int postdiv1;
 			unsigned int refdiv;


