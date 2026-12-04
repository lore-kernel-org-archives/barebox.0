Delivery-date: Fri, 04 Dec 2026 13:38:06 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZSYA-006Dog-0I
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 13:38:06 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 964C520291D
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 13:38:05 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=OvkzzeX4;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=HGZZvfkF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AACvatTa;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796387885;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=1z9TOTFO6OQYZ+vyQNWknXETMojfFeBiIUyVX1gQElA=;
	b=cwcV7bClONOgoVJHScRmBXAer5nvPV9SI2/SsSYyzoiODpNhrid4B6p5FrjGx4NA+y+GwZ
	1u6WB5HTwkc8dWqaXaOlSyWxfroCZX12b8H6yd1xcQlLT1skpF9R05mAr986MQOuMNuosw
	yF69TnrtmDGZPK3IiWIcCen+rvVDGPI2dGJjSfbnOn/X+z+JaFJj4EJj3/n3D2YEjQaYvY
	j6UhQoRvxHjsEJECX022tJbfPd3ZIJMCTRY5h6xVy1VvtV8h/3Z+Ulmh5w68ohZWiNsqUy
	xkJQ32hHRURZTc1lfGS8IV/KAP/XdsuR+mXhZVNMfI2gd4FnIx4epjFfbrKIyA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796387885; a=rsa-sha256;
	cv=none;
	b=YUe+IIuRFF97Cy1amvugLa+7kVT3fSfx+O3hE/xgX1phUsoClplr8I0AsuHm5oorkIC3oD
	R6bOKMpIlM7oYdx0b4Cra3rkKLgwpQ3ZMbghhP8QjmfVio94uTW3yrv4gdxS9G46qSzyli
	DfRcfFjgghbJMbtHX8C4f67XEfLjvSEGQRUk6m5gZHJraI+Mvdmf8S39eYHoanZwc8z1B7
	EFwxZurif7pjwoew27Wq7j4wswlpCY625Sn5JnISRA7AZVFhHhE2XEIW96XwXSzbXlmAA3
	LMarU7qHhnZAHhtIye2oDH1acGRE7tzqM/lSc2eEMMYlQJ5OsY2ltsJ2O8xgXg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=OvkzzeX4;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=HGZZvfkF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AACvatTa;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1z9TOTFO6OQYZ+vyQNWknXETMojfFeBiIUyVX1gQElA=; b=OvkzzeX4WRKpos
	6M8ZSbE3M1wvPwie0Ft7/DHPynGcJvCnsz5VEJcVyKdjtIwbWA76gfRgzcfY4yp7QjuUbHaWavEm+
	DE80roTVlCR077cryB6JJT57WnkgNlbUV2Fr/mrXSlNGCAWNf4nDS3TGCJvO3C0rCG26/SZ4XIUzs
	e6RSO0k2FRLqn0BOrJmIAX834Tti21A+/iWzK0r9Pg43B9WrNf4z4WDjdSrNzv/zcfnG+8qNrb4fN
	PDyRwZOa9yg41dzxFAfPPjRC2JJ4/WA85N9iCnxnzupcftElo3ytZND0RhI6FBDXv1X+AWh2s2b8E
	u1WhQpCpxYJnoR/p4kSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSW8-00000000IKB-26Eo;
	Fri, 04 Dec 2026 12:36:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVh-00000000IDa-0mZl
	for barebox@bombadil.infradead.org;
	Fri, 04 Dec 2026 12:35:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=1z9TOTFO6OQYZ+vyQNWknXETMojfFeBiIUyVX1gQElA=; b=HGZZvfkF4/G/jF8SeBDB1IZ94e
	L8jk0KiRlP/RQzLdvvBpxlrifIcSaaUmTsw9oyAOE41i+HyzVV/YBK6uhJOhcmUMzbLAB3o4Ffeh/
	LrOTTBvf9JXddW7ON3gSTR2GtcekSf3pOzlFcCT/g/CWYsaMTOo3Inc1ZTqBbGIZc7X4HsgBcpHzc
	igDVBif7VmH/bgYS+c9JWJSDIa9oUYzwImDNHMaFLO9BMa0sP/tYXr+gOZ3UEgKymCoploA2Y6qc+
	L03Ajs6F0aPfrXvvPQlnKwZaq8jEL/X970Ju0kyuDjbbyl8jehxfWhzue1jLoCrr8xtTayLpXy5rO
	7pjHHEkw==;
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVe-0000000EOD2-1UZ3
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 12:35:32 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso4796071fa.1
        for <barebox@lists.infradead.org>; Fri, 04 Dec 2026 04:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387727; x=1796992527; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1z9TOTFO6OQYZ+vyQNWknXETMojfFeBiIUyVX1gQElA=;
        b=AACvatTaHdphQFvN8REE/K8Y0nPruTJ46+mTARaKYkoUfNKR7ehkPHyJfLupQuH2YK
         ns8LCOui9J8uwbAUOXHvWdC/Dh+Oow9KUWqNtSYifWcfr5/RHzhM1YG0zYsfHp/Jp1j7
         hVAV6uyslu88bf61+8QBPVJHyKGN6swe2QWwxtnhHQo2m+vO36QOVLTzUK3IPy+DKqd5
         f3mi9QN2okYBCW+4g11eKw83exUg1d/mKdHguC6QmEMhEOS0kLOkgl/kC+jr5z8J4bJB
         mNdC2LbqOBmuY1xVzvimA5R+UclTvafpUaMF2NRRIc/v2cnahcuLaLS2qISNVMisYIT+
         xJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387727; x=1796992527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1z9TOTFO6OQYZ+vyQNWknXETMojfFeBiIUyVX1gQElA=;
        b=2ZkFait2JmcSM+NAbJ8lg6Jf7ekhZRtpVHSEQ4WgzJhSP4IFKUS1aPFm+p7e9Xsq6R
         PQYhNtrpB/upw+ob3jtpZJxWhVCHPjCVvG8EoFQqMPgh6X36stF3bvI2VrTGLLRtxaRA
         p3R5MtIAKSKkxmhUPCGtX0Mris0efsTgJxfv1L6N3P35KrLBg3r/m5GhUzQMQngU1dvw
         RqvwvuQKLeAu2BuLNEXFF1niYQKr2iLl6cSXRWA/Pz+svLB1fSyfgpYV6ihuaowyjFes
         zMrAPA1n010D7CiydGVURvhTLJv1V1pT6vw6ktmtPFf9XGHMnOK//ZIw3vkJddeTNoXN
         wcqQ==
X-Gm-Message-State: APuU4Z9r9N9BInO4OXQLEWMzqUVIE1a0ayMsSX8x9bFpeRikvpms7OF7
	lsaLQiar2lzRiYdIn87GvvUNQlI/cS3m3qsytcHZTtrCmCOct3KsMvem1X/ZSomR
X-Gm-Gg: AZFdTZc/2I503iL8aSOHopQ6j836OcMNGCivglFos43y+Z8FlMr7sAgPYOEy7C7oec3
	OUTmeGD9FfdniroR9kT53NlfdUx9O0/HxY2cEKFGvX95cxH9VkTe6qRpCzSTB/b8aw7qRz2MCi8
	kSyv5VNtJjypS2p0XdeWrPh2fX4HKIf9Qi1vJg34LNZN4nhofrXwoWwxodE0VA+qDOX0GuNX7ge
	J5TLdooiCMFJkVDeTKkd6DRHuSNbkD7FRvGJoCo7tdHThZ6KdYcBjko+bxa6LaiRMUKKFH3QPAk
	SINgdmAnCyGPrKyj0PGpTp4S5rVch+LNnnt937/g4ONueEPYweSXm2pvqXXFbnG+vLru6zwj4Xv
	OnkC0sz+B63an9KNiUAq9owvvGBFnThxY1isRx+Dq46B6eBHNAkoEdpzMyF3BRzz/KDaFk9MFwi
	026FovF0BfRzzkNiwmzCudzc9Vpp3xUX4dNWNUmWkrzYKOpfZC7G/vcrJtwjqRncNaMfhAHDAs4
	OSSXsQFHH2r+OFVuEJJIfBigw58akTS/c2ef2NSLuGQOd+v1whDnImG9bRbf4g/ALECUArlHyBY
	2r4q+XQfKpOoFnL+JacBtKcmZBXbErMKwA==
X-Received: by 2002:a05:6512:3d27:b0:5bf:a6e9:4cc with SMTP id 2adb3069b0e04-5c385f420dfmr447598e87.1.1796387726614;
        Fri, 04 Dec 2026 04:35:26 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa2ad1sm583268e87.64.2026.12.04.04.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:35:24 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/4] clk: rockchip: Return twice the configured rate for pll_rk3588_ddr
Date: Fri,  4 Dec 2026 15:34:58 +0300
Message-ID: <20261204123458.3787582-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
References: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123530_408569_CECB1F84 
X-CRM114-Status: GOOD (  12.29  )
X-Spam-Score: 0.1 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The RK3576 PPLL is registered as pll_rk3588_ddr, which shares
    the RK3588 register layout but runs at twice the configured rate. Barebox
    enabled the type for the ops selection, yet recalc_rate still re [...] 
 
 Content analysis details:   (0.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:233 listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Spamd-Result: default: False [-11.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW_WITH_FAILURES(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2001:8b0:10b:1:d65d:64ff:fe57:4e05:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_MIXED(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_RECIPIENTS(0.00)[m:barebox@lists.infradead.org,m:eagle.alexander923@gmail.com,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ARC_NA(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	MIME_TRACE(0.00)[0:+];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,gmail.com:+];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::233:received];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 964C520291D
X-Rspamd-Server: mx1
X-Stat-Signature: gu81up7pjgwy5ueqgtsgiwqri5i7htao

The RK3576 PPLL is registered as pll_rk3588_ddr, which shares the RK3588
register layout but runs at twice the configured rate. Barebox enabled
the type for the ops selection, yet recalc_rate still returned the
unmodified value, so PPLL consumers, including the PCIe and MPHY reference
dividers, saw half of the real clock.

Multiply the recalculated rate by two for this PLL type.

Ported from Linux commit e781bffc2967 ("clk: rockchip: Add new pll type
pll_rk3588_ddr").

Fixes: 81b2c56c7e9d ("ARM: Initial support for Rockchip RK3576")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/clk/rockchip/clk-pll.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk-pll.c b/drivers/clk/rockchip/clk-pll.c
index 1268ec0589..77012f795e 100644
--- a/drivers/clk/rockchip/clk-pll.c
+++ b/drivers/clk/rockchip/clk-pll.c
@@ -923,7 +923,10 @@ static unsigned long rockchip_rk3588_pll_recalc_rate(struct clk_hw *hw, unsigned
 	}
 	rate64 = rate64 >> cur.s;
 
-	return (unsigned long)rate64;
+	if (pll->type == pll_rk3588_ddr)
+		return (unsigned long)rate64 * 2;
+	else
+		return (unsigned long)rate64;
 }
 
 static int rockchip_rk3588_pll_set_params(struct rockchip_clk_pll *pll,
-- 
2.56.1



