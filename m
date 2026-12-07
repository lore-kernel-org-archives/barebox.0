Delivery-date: Mon, 07 Dec 2026 13:07:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVH-007I9o-13
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7ACF820002C
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Fy3OLhjQ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="pFW/PHF6";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645254;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=PZfleaV9dcsQxYpTApi9YRIj+yel1zbJ41sALpgi98I=;
	b=OJctnQixjFHT0IJ2f8LoSdaL/+gs0K5te5NUOoSD9ynphfkm7lAE0Vqx9hhoRNrGC+oPSK
	q1IIPDllMIuJ3wOhxCGGHCchPlJrGQ8ukoH3yPQac8hJyaUrFPKrdx/VvLQt4Jweif/bXB
	keshU/bij3Hlax/joqoWkQXPBoxvPkFaytj3bl6yP7e6ynCz4X3/3YSzcAgZZXK8bJ60Y4
	gbHkMXS4TNlv2LNg+KCKYMm6vNRHU0I/T9woUpFfXrVQZ5Cs09qOmnmKHdJbvNNh03rejg
	MTpNiLDBur4xWTX8At0gDzuVi4D4KnA8wjz9XLFpacpyEyPb2nQdEWETTK921A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645254; a=rsa-sha256;
	cv=none;
	b=Hyc7W+dYmtIb8YceT/OjvqX02HrKJjEuLVIEcAnitRKted4/hToHYwQZZN+Q489/FzX3+k
	7+kODxYt1ewjzuyC5zApXZKxXomKufenxbEEz3p0cwxR/zy7MMdfLeTVx0wv33ITloCh7A
	OHMHDyIrmJXxm3629PJQTMMQqKlJujTbksD6WZtEE6QoQJ9hNP12VglfMfO4RFBNT/zM+n
	D6UdlTZ4m++/ir6rVbcUoocpnPvk3S0nxrcaaHGuIjxYbw4trd75SL9uv3HPMbL/nkAIGM
	GM+bfYKK6cD0/msyqt52+9f+kT8m84Xrn0EJAFdV8/JRNXKNGuR1zNux8DKWTQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Fy3OLhjQ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="pFW/PHF6";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PZfleaV9dcsQxYpTApi9YRIj+yel1zbJ41sALpgi98I=; b=Fy3OLhjQNkHGne
	IpGO5TwUtNVw3xZZ0sQAv+I/qUNVG/f8KMxL8JQokdQLIsf18OFC9/qSRraSb59IC6ITC4dOmEaOv
	2CGmfO1FJBZIcM5P8d1n8DM82CtNZjY330y5fJMqwA89O7LsKF8+B1pPh7PvSEA/u7G6qqs+aobiY
	lOEMzYpMxOC3vDCAlfHimyZCqxiEDYhGh84P5RlRI29trR0hHFwnCNlN9vQVooMOqMTcLNY5lLQTZ
	fPu6SfCBARLFiMyZsdsKREtO4A5RTxhxq8NrEkgkbkh7wAPMlMuEb2b40nUDKjNipwlanNndLntry
	WpEsdXu5zhTM5jXimssg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQh-00000005VeZ-28ms;
	Mon, 07 Dec 2026 12:02:51 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQb-00000005VRu-3ewM
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:48 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c526cd606f0so337877566b.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644964; x=1797249764; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZfleaV9dcsQxYpTApi9YRIj+yel1zbJ41sALpgi98I=;
        b=pFW/PHF65TeCxMqwIaD8nwYYHU0GmjKGLYQ8ogjQm77ZmHds46wKbCbSf8bVg8Nmhq
         +j3EKqQWY0smsAD2a24QGzJwOUUsj1pKMecXC5o+pbC6GK93hHnYiPh5S7TrKTrYphl2
         e99hTmAyWIO4sZsp8FZx57of0Xbz6KSBOWPANzSSFws5pECdQdqTVsyC7KZXPJ281Gl6
         AUxTGxbH5nVoF07FdpZTRru0GxAflI3QRDdN6RxDcN8aTw5Nw0HiOFOON4X1TpOj+GYQ
         ml3TUgKb7D0wNYxr+mvbsiLaeJ62oj+ct5g4CCKZlVvZkLAxrBGliOO8iXXRsu+JAIq2
         dRxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644964; x=1797249764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZfleaV9dcsQxYpTApi9YRIj+yel1zbJ41sALpgi98I=;
        b=gLrgCuph1UtuODFbD2f1RPiyT4FyyMXxJ45fkVl8a3LIbZ1TMGb4SqyAk9sxlSgWPQ
         CKr2HNMzZzdn7m9eaQhc2P2IU/fk1KIwbOwWaOUNabnRKrLyp9BCOnBOv2rAn2x4pn9k
         TR7QNJktXUyHKZBwFf8wGGrD2CwmUnqT5ZLgOhVu6LgOz1qa/eAUiVbjDLwi5CQ/q9Rq
         C4+QJIsIA3Qkt5uYRWMkvG0M63YESzXgQR9Tw1KXAlanjsaWKhEQMbW/stpr1Jo1C21D
         SMzDYbmyTh6hc+7KE8TTOApZCoN/0gv8Ab7tIYujJjp3vgAt+PNOTBA39MzNjYNQOJ6l
         Be0Q==
X-Gm-Message-State: APuU4Z9vPPBMUJh9x5pbyt7TM7dHngrV7pqcZLGmou0G5+dKC+9kqcsn
	jv+a+fB/eamP8EZW/wOBj5gBZZzb2yGMwP666p/D3KazuqMD0Dv1C5WV8Q/xq+tH
X-Gm-Gg: AZFdTZdd0AoW+HSutV7UvfVw0mMkbJ4uL6jyW+gfy30VmbNTsflfQrdAgzmpPCWdCZt
	AGg4ULlsJbyNj8HIZdPcpLbk9BFNf/GjzTG+wAq5Xblxo3yKvlV0bhJoz0ilYhlX4ukvcB9a+Au
	PtJI0vPENwL6BrrxDSTElr4zi024eTNJfEeD1sDhqX5G6BvQ2YJFC1RMWz7jlLLVmlvY54rjrML
	s7rHod6aTC7agjdI3lCfDzUko5XNLH8htkST9yvcSTmXGlq767AJDx05+tS69GxFK/NtPXO2qON
	G0kgGi85OJqcXUzivVKe/wrIftKvN6cbb4/mb1AacaPog+31a3ny3+wMw2o1sBAWrBFWtfYEpq/
	wSxYAEmq2P0qhp3ZJw9r5Tt1ORayom8kR61OHqfesGKOqXdJ+Q+GgweHGhPVJxPeLaasd16U08P
	TSc+9Z6hsIBWm/U5UUyIVZQmNdA/JT5fSz4UkFeVSnWY+ZbKnlwNXsq089c0AoDDVhbJuIo1EId
	O3iF4zL0exBW62MYD0aPL+z1zIFabBJPm9tlNMAo1qFE/57MrUpGVJbljMVBjbpc6dK4cdgSmQi
	AZf3YL8Cy3U1/SiQpd6yF0LnLE7OWdVdRwZgGySxfWzZAPi6rLVwveQ=
X-Received: by 2002:a17:906:9f8d:b0:c51:caa:607 with SMTP id a640c23a62f3a-c526221022emr558617066b.19.1796644963625;
        Mon, 07 Dec 2026 04:02:43 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:43 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 27/30] ddr: fsl: drop the redundant interleaving check
Date: Mon,  7 Dec 2026 15:02:02 +0300
Message-ID: <20261207120205.1383217-28-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040245_975334_E9B8217B 
X-CRM114-Status: GOOD (  12.68  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  setup_cs_bnds() splits on popts->memctl_interleaving, but
   the second branch repeats the condition negated: drivers/ddr/fsl/ctrl_regs.c:2362:14:
    error: variable 'sa' is used uninitialized whenever 'if' condition is false
    [-Werror,-Wsometimes-uninitialized] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:62e listed in]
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
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::62e:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 7ACF820002C
X-Rspamd-Server: mx1
X-Stat-Signature: u8dn7p9agkj6pj44zp167tcfusy6m111

setup_cs_bnds() splits on popts->memctl_interleaving, but the second
branch repeats the condition negated:

  drivers/ddr/fsl/ctrl_regs.c:2362:14: error: variable 'sa' is used
  uninitialized whenever 'if' condition is false
  [-Werror,-Wsometimes-uninitialized]

The field is an unsigned int, not a bool, so the compiler cannot prove
that !x follows from the first branch being skipped, and it assumes the
case of a non-zero value that does not make the first branch taken. The
case is in fact unreachable, so replace the duplicated test with a plain
else. No functional change. Same for ea, which is assigned next to sa in
every branch.

Fixes: e3d7b77adf03 ("ddr: fsl: Add Freescale ddr driver")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/ddr/fsl/ctrl_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ddr/fsl/ctrl_regs.c b/drivers/ddr/fsl/ctrl_regs.c
index 7c882946b9..90aeb73e98 100644
--- a/drivers/ddr/fsl/ctrl_regs.c
+++ b/drivers/ddr/fsl/ctrl_regs.c
@@ -2359,7 +2359,7 @@ compute_fsl_memctl_config_regs(struct fsl_ddr_controller *c)
 			}
 			sa = common_dimm->base_address;
 			ea = sa + common_dimm->total_mem - 1;
-		} else if (!popts->memctl_interleaving) {
+		} else {
 			/*
 			 * If memory interleaving between controllers is NOT
 			 * enabled, the starting address for each memory
-- 
2.54.0



