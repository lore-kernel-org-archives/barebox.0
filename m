Delivery-date: Mon, 07 Dec 2026 13:07:19 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXV1-007I6z-18
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:19 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C9DFC2001FC
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:18 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MRTKCqf7;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gf9ZIcvY;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645239;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Jn/ZX1PqtMnZmL2XXzls5LttLL3b+HlR2Zq2MQR1vO4=;
	b=ZRGWbPP7ltj5pR3w2uYj0Hwe0cstwu50GwHVu2FyVoLdEUmgzoxmf/S7piI+ofdpup8/39
	JaQQ8z/McoQNjcFIouHyYeHAicrNGflliKHCMkaGmdH3Uvl3aupPlTuTxQynX4VtUxRO9r
	xqKmFQ6nq3r058rXraj1nYKhxbHULVX1ZL7P90gYCkM+CVJ+KqdEDpJJnPksxXtBMdLb0t
	KuUOMSwRWTHZS4kkHuZ3DpR7HfD0KcVstiymIUajob7Hs3IdHad2GTlK4JaagNWRY6W1jp
	jKz6MHl+10z4YIBOTViiNDcpN6bmNE5j/JDw/gvp5BnMo5RRuvHPR8Px0BXmig==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645239; a=rsa-sha256;
	cv=none;
	b=Ef8BQIRnvwUC25CKMc2LszPky89jMDwhP7ibq9L4lZUShqwE+LJv9tpFsSu6dHpMxkx9Ef
	32DxMyu0jaiF+HskEz8KfrOhFumQv4TaUyiB9iy/XuoRYD5RDzzJcbV13Yb7pX8is16oLQ
	YB5vT5vaJpA57yW+BJHxCTcVcUIF/fr0bQAUdnPcj6oVOELXiB0ZePKvLQ6jXhNeDkMIA2
	oKWHGk13ZNFtvwSmYGk+aznfRUJJccVYoEOF781PyFlIJYghooe+nup9mtFIpTZutSMpu7
	ljJVthgwqkOmtF5cbmJVuKh+ri7v/RE6e+xMJZKR0D0ji8nd4ghjdAPPRtI7Ig==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MRTKCqf7;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gf9ZIcvY;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jn/ZX1PqtMnZmL2XXzls5LttLL3b+HlR2Zq2MQR1vO4=; b=MRTKCqf79AXtvW
	Yzj9ZXo5JgxEZPhpRT21E/Jqyt0yGjenZHqaYynWXUtldZL+g11ie9Hh/YvI0REh8fXifpgJjdq5q
	8Zkzbr3SDrBuhwZSdPr87LcLVWDbkNYPI12XHoygXfP2PwalpAQ1Ejvt28Fp6ybA/nA2hiqqPIgGe
	OU1aEKM2I3xQkPHYcuSkmUh0VAFiku8F+bw0GryVKN9K9+BT8VwVOA6VjNNLL0zX9fyPtRE8oj9zg
	aNX3H9s9LGJHA9AvAiwAV4Hr678De+zimK6LuYS8r4DDveZCjcjjEfdEfWu++QxmzaKYSnKCTkQUs
	sNfbsuBnK6+HEzrqSRqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQS-00000005VDp-07xw;
	Mon, 07 Dec 2026 12:02:36 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQN-00000005V0s-10vm
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:34 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3986224a12.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644948; x=1797249748; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jn/ZX1PqtMnZmL2XXzls5LttLL3b+HlR2Zq2MQR1vO4=;
        b=gf9ZIcvYV7kQMmXdBwKOasXcNx8e+2I1VjVl6pgHzyohnuplHvgji5UQBLwl1CjJbO
         Z/NAo/Kdw8+u6CKwl2iyeK6k/+32ZKITEjZJBNfO66i3i92mChsKItRTmggvoEJXMzyy
         AK3dtE6YbLPqSoAThBVsPqTozKCIP7waO+lU+gYl7NR8dZU8qBBueD+8O59NAOwGCYKs
         VbwwyRAhqypX0b34B3aUqScDCGUy3wTF4IDoiqmI1/7v4u6454cqy80sTjCVnltvKKoC
         BKV7zAXQC6MJXdQRWTYXam4faI3+tIYXm0drafZ7+YVyE0LYpnwGh9u7PLXwr6Qw3EXT
         7bMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644948; x=1797249748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jn/ZX1PqtMnZmL2XXzls5LttLL3b+HlR2Zq2MQR1vO4=;
        b=A/U98jKhNdfjCNDNIoPk7mWsWQUNuLkLY2N0+eZhUptxAPxsw3w69hchwhyId0sAoQ
         OO2ytfi1vFYUTub7FM1u5vL++CdY1SXih39eB4TiKDvJyFF6A+4N54WPdUHCUOZ3FWtx
         3dTIP5I3oV65qlmh/0qtPL0/LHFPGWQeLKzB6CIeG2npnD8mLxuefGEwy+PEbgDO1jGU
         uNP7Qtjla0Sff7y2nvPitYS5FhcaMFlVX28JQWq4Wg5hEIThjSiq03yWYcXeSA3fwRkk
         1XjLy+gJHRH6QN4guz0CTxOUddjyOmrzwVUk3e4zSphwZHHXbB2v3Ttiwf7cbuJCWKyV
         6xog==
X-Gm-Message-State: AB4q+uEjywPgpyp+Q75xs2PjZUGKrBBcQEbc6favVBPueHtfUZ2qZ0yc
	bVctKVnBdesfGVihKCY6Lvh0XTSADiXE0kv1da2DIiqGlqZ1th5BOG7HC8uOs/oo
X-Gm-Gg: AZFdTZdCYT5KEBGMJxfBHwgJK202hcGNYDSUgvo5WG4Fz0/x6k9kvVr3erTkkUIc5s6
	vQbEO+svTqSt/7h2fqazBQwqBf7QTQ/IAutJhNsEQOoeiO9oEgGKZa5Q3F82Qqx9TkUL5DnqPuq
	2aa+CGnz36addlc3YShUVkWZ2EdU7OOcrdXGPVhKUmEhRpDSF+1CyUNuy9FsdL7XHJG1zapD6+O
	uT+YcFeUxLVBjAtBn7IkTHpmneZrWMYkki0cW//mJnuQM/Q4QizuR20PDooonAJoiv56F9laXZO
	OxbuzqPTrPxA9Hxi2CdqebMN+7hFlAMp3gPLtnCNl4US2/CEAtDvok/t6aycQogwijFol5cnbqk
	UJXHi1+74NxNEzDdygV8o9PaHBfnTUQkQf8gY09fK/jkZcou61QxlK09zcVZ3guysoedIAJJTC2
	BDfZMUKL/cS6ACsH+LCvBCX9WQW63kOUwhgab+PXyg3xdbUocDzTvZsFSo8Gtp8BX77tQ9mqz5p
	wHNxWzdj5nUUpfLkykp/gBA9tbnpx/hl/o9d9Y1nS9QTOPQlhYpt4mRAr350CCDHy3+YMRU4dE4
	PityaIUWL2xZUpRJdre57JjpsTXL7/CvJAs=
X-Received: by 2002:a05:6402:c749:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6bcc0d6c000mr5980786a12.20.1796644947739;
        Mon, 07 Dec 2026 04:02:27 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:27 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 14/30] net: arc_emac: drop the pointer to integer conversion warnings
Date: Mon,  7 Dec 2026 15:01:49 +0300
Message-ID: <20261207120205.1383217-15-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040231_338871_FEF712F5 
X-CRM114-Status: GOOD (  12.39  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The rx and tx descriptor address fields are 32-bit, so the
    driver stores the buffer pointer into them through cpu_to_le32(). On a little
    endian host that macro is a plain cast and the pointer converts [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:530 listed in]
                             [list.dnswl.org]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::530:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: C9DFC2001FC
X-Rspamd-Server: mx1
X-Stat-Signature: sujpjmnqrq6fgzpa8mzzcw6xw74ykzpj

The rx and tx descriptor address fields are 32-bit, so the driver stores
the buffer pointer into them through cpu_to_le32(). On a little endian
host that macro is a plain cast and the pointer converts implicitly, but
on big endian it expands to __swab32(), which takes an integer. Both gcc
and clang then reject the build:

  drivers/net/arc_emac.c:189:16: error: passing argument 1 of
  '__swab32' makes integer from pointer without a cast
  [-Wint-conversion]

Use an explicit unsigned long conversion, which is the pointer-sized
integer type the driver already uses for dma_sync_single_for_device().

Verified with a MIPS big endian configuration that enables the driver
(ARCH=mips, LLVM=1): drivers/net/arc_emac.o now compiles, while it
failed on the two lines above before the change.

Fixes: 2766fbbf4498 ("net: add ARC EMAC driver")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/net/arc_emac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/arc_emac.c b/drivers/net/arc_emac.c
index 520b9e5c2f..2377461073 100644
--- a/drivers/net/arc_emac.c
+++ b/drivers/net/arc_emac.c
@@ -186,7 +186,7 @@ static int arc_emac_open(struct eth_device *edev)
 		unsigned int *last_rx_bd = &priv->last_rx_bd;
 		struct arc_emac_bd *rxbd = &priv->rxbd[*last_rx_bd];
 
-		rxbd->data = cpu_to_le32(rxbuf);
+		rxbd->data = cpu_to_le32((unsigned long)rxbuf);
 
 		/* Return ownership to EMAC */
 		dma_sync_single_for_device(edev->parent, (unsigned long)rxbuf, PKTSIZE,
@@ -242,7 +242,7 @@ static int arc_emac_send(struct eth_device *edev, void *data, int length)
 
 	dma_sync_single_for_device(edev->parent, (unsigned long)data, length, DMA_TO_DEVICE);
 
-	bd->data = cpu_to_le32(data);
+	bd->data = cpu_to_le32((unsigned long)data);
 	bd->info = cpu_to_le32(FOR_EMAC | FIRST_OR_LAST_MASK | length);
 	arc_reg_set(priv, R_STATUS, TXPL_MASK);
 
-- 
2.54.0



