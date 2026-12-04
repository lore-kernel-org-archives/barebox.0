Delivery-date: Fri, 04 Dec 2026 13:37:19 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZSXP-006Dnk-0n
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 13:37:19 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B3D30201A3F
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 13:37:18 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="r/D8Pfcx";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aC5vReEQ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796387839;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=uwPIAVgJ5pFuAF9hGUwK6iQiU9987F9OiCjNZ2Rv1Gg=;
	b=c4PqpEeR8aYTlsM15X6HtHy/+sLTaUeOAB/nV9xwBU1iUvOXFRYHEGwCYJFzZl2u+gPKvm
	VYEfeXzTeXpkefGLLJpis/honhBXJ6yPQJQyn1QWlA+1DuX2klPhXXWvzZPmIOwdvPpOWd
	YTiCZ8ecDi6RdD6WnznY3NpGVAfo6AEgwfaoOitUxRJN0LCJxTq0cSl6jon1wXKmnBd/84
	LmM8xqQQlgKLCe+f8T8aEF+P4YVvhacJvcOaL/AG/DQeYys6kARJq0wb5W8hXTtYitCbbp
	Z/NT8USmR2hp+FzI4aD6/t/X0d9Wy+gMWqhe+q1oYjQvpjBq31rhDCffykUVGw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796387839; a=rsa-sha256;
	cv=none;
	b=XkoMIVSTIM+O5l1bRYEAnjXfwmPK3XZ6nxbnPLekhapAqCK2Qefw6cNu69Wybzf7QnUsar
	jLcJxVKyq9tuH9kSK92BRotUvX94qxdBfp+3KmDYuMZpyl1LwXSn6RAjgI/Ns9iFChJW9n
	RpKtdvDKqOK2ye6aByYdtC5VYpmcNu2NjkJroXWBXqjMV0BOlqVbyB+TislmSMP1HHnWsW
	D7CAqscVt7gqwHNA6B1AGGTXxWUq+34xlq9q3aeUTvTGuUZe5YkiwL7TFNJ4kfqI6n4971
	kseXQfaz2LNxQn2CoORtQkvFTVcpXwLYPhRqUEgAvOcPRpBTIzCX3PvMIyimEA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="r/D8Pfcx";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aC5vReEQ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uwPIAVgJ5pFuAF9hGUwK6iQiU9987F9OiCjNZ2Rv1Gg=; b=r/D8PfcxA47nAo
	9quWgX4xhCiTedTsU4VUCDSMaZcc5PRcmD3xgdOT9wW5i0XQH22d4iXVAtbkKHD/69l2pTaT+bAWI
	gK2FsNRkLqqLz675K1YKP/FfxlOILz7lqnGRfG9vPDd7b0he3HbcK2OASVBd9ixNrc+ZrBg6L7U+N
	VxLwcx8+82Amu5rY2FcoCGFNFwOye3jtqZuxva0MKMVt8c7qWZucGKUNNTBNOrreexAYbr8hhVnPq
	tWUio4iUF/9w1XAgC3KBRU5iREH4t1lrp92VWQoRm5nUw6tqNEmUwzYgwi754rWQ5bOzwOcf3Ovff
	iLMV9FlcRnaXMDWwRfxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVS-00000000IAy-3v6k;
	Fri, 04 Dec 2026 12:35:18 +0000
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVP-00000000IAB-2SPn
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 12:35:17 +0000
Received: by mail-lf1-x12d.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso583481e87.1
        for <barebox@lists.infradead.org>; Fri, 04 Dec 2026 04:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387712; x=1796992512; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwPIAVgJ5pFuAF9hGUwK6iQiU9987F9OiCjNZ2Rv1Gg=;
        b=aC5vReEQdVeegGMONrokluJlMo0uQQbjjGSM52/MwDaf+dNqVl8tQGHeHSKRJ5qz9p
         ZxAEBQmOlsVVgOFEGqhIMG4ZzdN67BPbFvOLAywXI8Hmc9vr3aRWeH+rImarFWFs5T9E
         0r/bJmwQQt9jfGfKJwtU5fQcGBeIZWS1HOeH6GeLSl1o1DLvb5ngV3OXAuy4vaYQhB0O
         yfcyxC3k3/wvLqpM71Z5x08jsxYF+3p1X3W4UshbONwNS+g5pOf+RUoYfOMNzVFujhbA
         +1NicHqblx1UlcAfoILw9fYjsz8HUKXjphFLv2s2wDnk2t/MEuvRNQ1ceEPRwCnxTWkP
         jQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387712; x=1796992512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwPIAVgJ5pFuAF9hGUwK6iQiU9987F9OiCjNZ2Rv1Gg=;
        b=0q1UZw2q3nSZvBmtamDfa9ik8WOKdpVFS4MJS7wehODgHFknwCyc1aD9seDsa74ioV
         fx21JrM/AwRqF4FJATIg5XXr9h1lPWCMEA9Y3sMhUQgr7I/fBlZd9dqwA474tG+d8JRS
         Uj1rl+P+DzQoHyYUJO4EZ+vNbmWRtv9NwP5aiHP2q4u2j9mEHYyJ6RI4t6/3Dw9+e8EW
         xQ6jPgmIrUl+6+AP4X2u3aEPYxgOCvNl3BP3DBkqkd+ya0nPv0ZyKNO97lk0mWdLzSvl
         TuQLnH0g9t2b77Uan0vtCgVykDULiXabfvzPza+Cxzz3NLOILSID4hbRVdHBc7ghLNDt
         eWyA==
X-Gm-Message-State: APuU4Z+IJq4WdHkcPJ/htoMBsabyF0lh4zSHDFDcmX33gtlAG0GbwtO6
	4VBQWcNWcQfjoIH6V6sWKE2Avu6ZBib549q4TJOLD+VBFg5FEjRwCjk+4PMKW7dB
X-Gm-Gg: AZFdTZexi7QOOqs5wp7RrIzk9QO7z3No/PXBCz0MPqg4/5XBKoccDYWq18MrOP1yrIi
	45YPv6JI+Mx3pA96PxYkc1hDLMs18689/cLjmZnKQDyWYdbmJQ5ZY9BkBU8/zN9E+r4BigAXtoU
	ICZg+jXCCZM0mwm9YJ6fKK+TbevwPLYuXB1akoPiSeX0OZ99+4Use6fO+SCFRNtJX31Lb6AGBT8
	VpwDnYQ81GcITL5P3u0ZNXHZzGdScBA6AffkmBO57c5PTjAd1ceVATIhmeS4eWwN7GRVLJSKVFt
	XIpyvN2+aETveLrJzg08rExe1tl/CNVGKmJi9XUpSNYIo9KrtTRlUL1aol4/RobCsemWBozipE5
	bjP1KMM6wI9HXP/DGKtqOByLgZiBQZA5RIqpRpKsU96SyYyqbybP6WCajLAElEd3J7Si3IrXlRa
	CTOEkEH7YpzhHm74YaoqxfN65yDmyCXvH8c44yr6N/ZXFLLBkQ7o6xzfOvdcXrFdzb3gFgHLlk3
	OMFLD9teTxvVFPGu1OceeSzJyOxFtV52+aRWqe1oemJCxsN13Bb3qZ8ePSAPgsPKRcgcVs4pEI0
	a8+0BSJZXxURBwa3vP+notAXaCFZsjmI2Q==
X-Received: by 2002:a05:6512:3d0d:b0:5bf:a4e4:c329 with SMTP id 2adb3069b0e04-5c3861e4893mr469639e87.64.1796387712165;
        Fri, 04 Dec 2026 04:35:12 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa2ad1sm583268e87.64.2026.12.04.04.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:35:11 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/4] clk: rockchip: Fix the fractional part denominator on RK3588/RK3576 PLLs
Date: Fri,  4 Dec 2026 15:34:55 +0300
Message-ID: <20261204123458.3787582-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
References: <20261204123458.3787582-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043515_921974_498D285A 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  According to the TRM, the fractional PLL coefficient should
    be divided by 65536 rather than 65535 to obtain the output rate. Fix the
   denominator and add a comment with the TRM provided clock formulae for future
    reference. 
 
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
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:12d listed in]
                             [list.dnswl.org]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::12d:received];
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
X-Rspamd-Queue-Id: B3D30201A3F
X-Rspamd-Server: mx1
X-Stat-Signature: p6toxeicg9cb3wbto7mhymytkrym19if

According to the TRM, the fractional PLL coefficient should be divided by
65536 rather than 65535 to obtain the output rate.

Fix the denominator and add a comment with the TRM provided clock formulae
for future reference.

See RK3576 TRM Part 1 V1.2 section 2.13.1.4 Setting Guide on P, M, S and K
or equivalently RK3588 TRM part 1 V1.0 section 2.17.1.4 Setting Guide on P,
M, S and K.

Ported from Linux commit 52aef653c3d0 ("clk: rockchip: Fix the fractional
part denominator on RK3588/RK3576 PLLs").

Fixes: 9bc05092e9b3 ("clk: rockchip: Add rk3588 support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/clk/rockchip/clk-pll.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk-pll.c b/drivers/clk/rockchip/clk-pll.c
index ddb8d613e0..f07c71462a 100644
--- a/drivers/clk/rockchip/clk-pll.c
+++ b/drivers/clk/rockchip/clk-pll.c
@@ -896,6 +896,13 @@ static void rockchip_rk3588_pll_get_params(struct rockchip_clk_pll *pll,
 	rate->k = ((pllcon >> RK3588_PLLCON2_K_SHIFT) & RK3588_PLLCON2_K_MASK);
 }
 
+/*
+ * 2250 MHz <= Fvco <= 4500 MHz
+ * For Fvco > 3 GHz: period jitter +-1% frac PLL, +-0.75% int PLL
+ * For Fvco < 3 GHz: period jitter +-2% frac PLL, +-1.50% int PLL
+ * Fvco = ((m + k / 65536) * Fin) / p
+ * Fout = ((m + k / 65536) * Fin) / (p * 2^s)
+ */
 static unsigned long rockchip_rk3588_pll_recalc_rate(struct clk_hw *hw, unsigned long prate)
 {
 	struct rockchip_clk_pll *pll = to_rockchip_clk_pll(hw);
@@ -911,7 +918,7 @@ static unsigned long rockchip_rk3588_pll_recalc_rate(struct clk_hw *hw, unsigned
 		/* fractional mode */
 		u64 frac_rate64 = prate * cur.k;
 
-		postdiv = cur.p * 65535;
+		postdiv = cur.p * 65536;
 		do_div(frac_rate64, postdiv);
 		rate64 += frac_rate64;
 	}
-- 
2.56.1



