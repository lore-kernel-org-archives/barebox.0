Delivery-date: Fri, 04 Dec 2026 13:38:11 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZSYF-006Dp6-22
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 13:38:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1C6D32021CB
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 13:38:11 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nU2Z5FSK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L5rkdM+r;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796387891;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=xNfCYFVrmQW22E1LEbMfN6YoF5jdAEE/A0vPrrgL9Cg=;
	b=ahUTdqXG/kl9W6HiXXziCKfmM/jmiXJWSOt6isEEvKOYNrrp2DRWgQ8WlCC19T/FCpjFI4
	lvrZ/TW1bA4TE1MXZCsUwSvJrb7VK+nk99VvFV9m359ZfWroo00/h8IFB1w/E5XO4Y6Q8A
	leHJVNCdRtQxwKJvzBmeleYZdL6bO0kRxOnYK+KYUzZ6UguNl9ILGvw32UaChtALCnCqPS
	uPR7tRqJXpXjrIIWosWfIbw124ClPzu6LfasKMoHgvP1A4UpuXVD1Cy36gpLIyJB+17HTt
	pRWmNig720PkQc8KjkQAWDyhzKmaz64hdhwGfXXakwN6u5ERgK58YyrAgYM5mA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796387891; a=rsa-sha256;
	cv=none;
	b=aDuvQE37GkX2ejo/9WUFygKRO512/CC9oAw4DDfzoyLYFeVQuT9RAdIXIVgZQp0Evfr7j8
	kK4iLNlaAkNnWrGxvaBHMiy4AdNtrJruvIzr4WQx7Haa6dLWq6JeDYg+K2hy/ZYg0IHjT3
	MmILCN3cDapfY7WVfzDmtgJrUTYgt2uoAs4rZELE8QbtfBz6mFPWjMHW7f6xbdkDgdGgDn
	ns85JjqPhSwPwIxTtGmf06p3VXI4qhS9HHaidy3pBmod6utSc3TqL15fJoows9L7yjLxWo
	3LReB6g+f4SgInt8IACviNRRstm9MXMOVPApi5jHNsBwWIGWsH/DE3H4hEkj7Q==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=nU2Z5FSK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L5rkdM+r;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xNfCYFVrmQW22E1LEbMfN6YoF5jdAEE/A0vPrrgL9Cg=; b=nU2Z5FSKVPqiho
	4U4zefEnoEexcdib+ESLXdW7A67dVr/52MHOduIMtF8abb8G9Fafaf1OvYmYfu7KshxZdgDmi3Q3g
	CQAy/ZwUQuP4IEMPigBevus/M7oGgz+7XQb+qVcY5zKV1x6K9DVkv9XzpGuTXt9N/WVmkPflSL8eV
	BjYnF40t3ThG+Y9cT0MIoZjq1eE8o6A/eMJ4j2LRG5NmKy9DH/Jdc8b8XZv4a3n9byOA1LeXxiePK
	InINRVai+d+NtPt3hL4JH8lLZXVGQxoKd7f7p6K4kgHmBg+1dhT/KAtc6sPXpx5fsTvlBh65Xc4Px
	CG3+kqx7eH7Pm6xoJSZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSWe-00000000IOm-3yAs;
	Fri, 04 Dec 2026 12:36:32 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVY-00000000ICg-1ccy
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 12:36:00 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c14f7768acso489224e87.3
        for <barebox@lists.infradead.org>; Fri, 04 Dec 2026 04:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387722; x=1796992522; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNfCYFVrmQW22E1LEbMfN6YoF5jdAEE/A0vPrrgL9Cg=;
        b=L5rkdM+rjQY2db36xLSs+VnfVKcPkSmvJoUYT7O5jQrekvRTJRWvPgP/WJDJ6JCG4+
         GN5XwFM6ksg+SFjm7jewJfHxKI/aoOq+pI2TvSrTnnteHIHY8Qk32Xjjv2S0NU+q545g
         TRGIiwWijK6SIBDugLjEwzFeKTKAL0MfIwJKq3qZ5IxSmkyA6nTvGXUcgEZGcaI02La7
         N6RbqbmAP2999e5J93AHkLVDI/dITSR+u+AKJljds8v9+Z2+Ze6z4HnMKnbv92R8fTb3
         C4nee5/32zisk13vhbh15lLZ6mNiK6RpzmVu+UJG6CnyNy3N8wqAuD0Pmt2YTKArO88G
         Ed/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387722; x=1796992522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xNfCYFVrmQW22E1LEbMfN6YoF5jdAEE/A0vPrrgL9Cg=;
        b=BtXy7FkYTyErdkrQ2BZZwOxh3HaLogthWFCZo/KKlRVKsVBP0m3B1rUpuHtYKjsoOr
         2Irog3TU5sIUKpXKzPGRhrLToYQD9yLgXwUqkE+hA9vTLUXRcmpE1x2p9wTGKAFRQUDM
         nIsI9hmaViDRq7jWbdcuFU1bvFAO4+4JXvicqFTnwFLqtQainfXh4+XvWaIHd8Mb1kmF
         uXzCwN+p7TWpF4Lr/Hymei2utpYZlZrRiv0UN2hpS3Ex7AqSfLmpQQznGjuJ4c4F68lH
         S7BICseVMySxwwkkR8H+KIasKNGIIQNB0n+MYkBaCfE2nXmQaw5ds0TXVCBoBVFW6VPD
         nkTg==
X-Gm-Message-State: APuU4Z/3Iy+1xwbSg9memrjYByhWb0lDspVIxphFwGLlPlE5vedH5t84
	PxdY1P53YJR/qx41YEUOAlbvN5vlhj6OAzrYssdAvYhXrXA/npYqzQjPGi4ovR23
X-Gm-Gg: AZFdTZeiE7Pr65wt2ssJQ+RYEWVg5acEUxfWoCUL7l1oBVBmZC4TPZo60ixbmnbORDJ
	XJG7pXP6ptpdeDc12VP1aDk0StVOW7tc87ldlhPYHuUpSvsVN8z3JyA3i7VOzJkb/ALojSuooOU
	cViKmJ1j8K0kDDJYHZCUCfxWwPGbF9NV6k2qweRM89xfpJIDCKE/LxO2OzqNUH0BpqfetuRZDf0
	/hGatC6NefEswU+tPtgSUclaXtAHM0VO+Znf/MDAR2zVA7YlRSrfGO4OvTmN+dZez6k3cti4406
	9uOKEqasg8fvghIxz6GFPZf83afxNMpUwrOdEyNYfMCxh0RNTv7RcCZ2sIM3n57Let945hPP4ES
	Sj8vJ7bWrmHLTVGCkH8R3Y6kFGAT5C+QJoXMdWb9P3bw27maWHyvYX1SMooUM04+R1O9RJap5/M
	Gfc+IF3Eix3nt2b6+Ey2s4vzl8yr1djZXLPZwE1C9mCaFqOyFHVRoc7c2ynCKf7sNt7tDYzOGPV
	rn0T3uQqTcgOmae3AT+X3ru+dnzvfzwFXQzlGD5iugEGXQPzHpumnMI0aRgcgPn7x8qXbEM5YPU
	9hhufNbCm7X3ve6tX+Dg9FbDcP86hpB0Kw==
X-Received: by 2002:a05:6512:3e08:b0:5c1:56f2:fdae with SMTP id 2adb3069b0e04-5c3861c9d6fmr444745e87.51.1796387722132;
        Fri, 04 Dec 2026 04:35:22 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa2ad1sm583268e87.64.2026.12.04.04.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:35:21 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/4] clk: rockchip: Use two's complement coefficients in RK3588/RK3576 PLL tables
Date: Fri,  4 Dec 2026 15:34:57 +0300
Message-ID: <20261204123458.3787582-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
References: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043540_193390_4F8FFA2E 
X-CRM114-Status: GOOD (  10.30  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The two affected rates used large positive k values that only
    describe the same frequency because the coefficient was treated as unsigned.
    With k now being signed, subtract the fractional part from th [...] 
 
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
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:12e listed in]
                             [list.dnswl.org]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::12e:received];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 1C6D32021CB
X-Rspamd-Server: mx1
X-Stat-Signature: m9daheceozgxhu9fbrtji3zgapaog9db

The two affected rates used large positive k values that only describe the
same frequency because the coefficient was treated as unsigned. With k now
being signed, subtract the fractional part from the next larger integer
multiplier and encode k as a negative two's complement value.

Ported from Linux commit 581478883477 ("clk: rockchip: Fractional PLL
coefficient on RK3588/RK3576 is two's complement").

Fixes: 9bc05092e9b3 ("clk: rockchip: Add rk3588 support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/clk/rockchip/clk-rk3576.c | 4 ++--
 drivers/clk/rockchip/clk-rk3588.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/rockchip/clk-rk3576.c b/drivers/clk/rockchip/clk-rk3576.c
index 3ca08fac84..f30cbe4282 100644
--- a/drivers/clk/rockchip/clk-rk3576.c
+++ b/drivers/clk/rockchip/clk-rk3576.c
@@ -102,13 +102,13 @@ static struct rockchip_pll_rate_table rk3576_pll_rates[] = {
 	RK3588_PLL_RATE(1008000000, 2, 336, 2, 0),
 	RK3588_PLL_RATE(1000000000, 3, 500, 2, 0),
 	RK3588_PLL_RATE(983040000, 4, 655, 2, 23592),
-	RK3588_PLL_RATE(955520000, 3, 477, 2, 49806),
+	RK3588_PLL_RATE(955520000, 3, 478, 2, -15730),
 	RK3588_PLL_RATE(903168000, 6, 903, 2, 11009),
 	RK3588_PLL_RATE(900000000, 2, 300, 2, 0),
 	RK3588_PLL_RATE(816000000, 2, 272, 2, 0),
 	RK3588_PLL_RATE(786432000, 2, 262, 2, 9437),
 	RK3588_PLL_RATE(786000000, 1, 131, 2, 0),
-	RK3588_PLL_RATE(785560000, 3, 392, 2, 51117),
+	RK3588_PLL_RATE(785560000, 3, 393, 2, -14419),
 	RK3588_PLL_RATE(722534400, 8, 963, 2, 24850),
 	RK3588_PLL_RATE(600000000, 2, 200, 2, 0),
 	RK3588_PLL_RATE(594000000, 2, 198, 2, 0),
diff --git a/drivers/clk/rockchip/clk-rk3588.c b/drivers/clk/rockchip/clk-rk3588.c
index eb6b4fde14..167f9c56f7 100644
--- a/drivers/clk/rockchip/clk-rk3588.c
+++ b/drivers/clk/rockchip/clk-rk3588.c
@@ -101,14 +101,14 @@ static struct rockchip_pll_rate_table rk3588_pll_rates[] = {
 	RK3588_PLL_RATE(1008000000, 2, 336, 2, 0),
 	RK3588_PLL_RATE(1000000000, 3, 500, 2, 0),
 	RK3588_PLL_RATE(983040000, 4, 655, 2, 23592),
-	RK3588_PLL_RATE(955520000, 3, 477, 2, 49806),
+	RK3588_PLL_RATE(955520000, 3, 478, 2, -15730),
 	RK3588_PLL_RATE(903168000, 6, 903, 2, 11009),
 	RK3588_PLL_RATE(900000000, 2, 300, 2, 0),
 	RK3588_PLL_RATE(850000000, 3, 425, 2, 0),
 	RK3588_PLL_RATE(816000000, 2, 272, 2, 0),
 	RK3588_PLL_RATE(786432000, 2, 262, 2, 9437),
 	RK3588_PLL_RATE(786000000, 1, 131, 2, 0),
-	RK3588_PLL_RATE(785560000, 3, 392, 2, 51117),
+	RK3588_PLL_RATE(785560000, 3, 393, 2, -14419),
 	RK3588_PLL_RATE(722534400, 8, 963, 2, 24850),
 	RK3588_PLL_RATE(600000000, 2, 200, 2, 0),
 	RK3588_PLL_RATE(594000000, 2, 198, 2, 0),
-- 
2.56.1



