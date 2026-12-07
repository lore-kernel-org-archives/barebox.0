Delivery-date: Mon, 07 Dec 2026 13:33:37 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXuT-007IZ5-0K
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:33:37 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5C612201CD8
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:33:36 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="rOwZR/6I";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=husb3VYH;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796646816;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=UyPEoPaC0w5bFQo6bnIFvBtuQdJVIOQSfNlHyChpe3g=;
	b=BKWfHEmQJvaAs/yDqfwyYsgZy9iUIf5i9g3q+2A9bmlqRqbCdqbtb/lxEQrKx8Jx6AAmSy
	7AYLlH15KGDAObvPbpOOq4okcneZDU4ekykt6KNkNuKlWwrtmTgdj3+1SFi7zlwWdcXasE
	tKJ+WcpJ4Cnu+BLbrVr1GZQEh3vPV40YKXPx+6tlJCh41pPHUyZVTpkkdynGSfotwPsG7g
	2tRT3ZVbRPqvCfhUYyXZiF1/7GHncHmfS2b2hnAkUW4f8d+Io/P+EURDyvgIHiKCZ/q0S/
	6R+S6u9zGmlBPWRE+qkk/DHK8QdJ7SSZPOyZWwyOBg2kPHYC4qRL8veSSNiCRA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796646816; a=rsa-sha256;
	cv=none;
	b=g8Y9drs+LR4PdwMyqAGLTPWW80+8HKrREdxcRJERJ86J+3L2FL1B99Zs7yOhcKO14+u4en
	kyGrdmTv2qZUdnn5J7E7ZXAcmdyS6s57NxH7bz8NWVw0Xr9IC/0gS+YB0j2RRXTTET1zQT
	QDef4j+7GoJLjt7aSgtw6PSm951tkUKw03Tf7HovovkCMqivd8GB7xgtVCgtniRqEOkEg+
	unKj/oDm/31G4W7aoUOCBq/i5toLpsAmeyWdBleMEYa/43lZjws+GU1DT6SMKEiTNu1Sh0
	7jg5wgdeQS6OA1tU/w52D5M8nso8xrdxrQWHkIzBprwyM9X5cGROqpB2NNB1Fw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="rOwZR/6I";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=husb3VYH;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UyPEoPaC0w5bFQo6bnIFvBtuQdJVIOQSfNlHyChpe3g=; b=rOwZR/6I98z0es
	EDpzFwq/jawPPt56vtn9c7iR6uWniuDk/PRw22ZvqfitxfsgDwnnlh3uuE5Xz4TexBWuLa89Q3/MB
	+36ZkF0IitScNsjl+Mgp8lPJGaCNqR5hHt1ujZ9A6kww4l/Rhd2LjhXa2KIbHXwCm41J+6izykXna
	3821bn36A+8FbOfv575mZrD6XlObkCGuRak7bMqGPWcQ/83gdOJuEQ43ax2hsQXJa1Cw4gAl+IH6S
	7+cGqWbYoSFviAbkf4t4NP/D17euB12ftqBn4pu/bxCrjL8a3QEVOhalLR73I4sxMODt+Lv0VbpfR
	zAwky8lcKiWUKtb1Wu6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQU-00000005VGD-1tz8;
	Mon, 07 Dec 2026 12:02:38 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQN-00000005V3S-3xQb
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:36 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5255770bf8so553741166b.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644949; x=1797249749; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UyPEoPaC0w5bFQo6bnIFvBtuQdJVIOQSfNlHyChpe3g=;
        b=husb3VYHOe4yI21syqFBgU+Hcmd4pAYMvBfv9OqzYl/vlAv83y4kokL/+jO+N/ytnU
         1C6mm6Rnm08g7JxGSMOSgU5WwbIIG60fSxcShqTck3c6a1FekzK3nNM6cDM7T1OwOnDG
         7itULdizbu+vYF0T5lKJySmzRpiLA6XveMYnNYH3sFQtnq/hjHm12gwtjXRQT6TkjJhb
         uQYa1osYaQvS1KhfO9aXCSsGzfucejVoZWVpfo6BqoTtZlh31ui5kIVwpH447LjApza0
         MckBpeU2dC0qUU+kZHpOdV9vIFvLid5hgOJtshdLZcjpyBkE7qITUgeORyjPm4OZu5Uw
         iHYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644949; x=1797249749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UyPEoPaC0w5bFQo6bnIFvBtuQdJVIOQSfNlHyChpe3g=;
        b=YdKCHOogb2nuXFQJ95xoY/8jrE2RG6gw2dBHC62Jue4Ye8KrE2s1Q82Ll6rypDL+Pz
         JHELZ33imMzofB+SokgNXqpe2BfFQ7PNkwsL37GppLGY18qcbB3IWiM0Ui5gpQTxfuzz
         cRZi16UDANo4KCz+otYPQLYcpanlAwahuNZNNTx4MxbnGc9g6flmDG90iudalWfu6aA0
         4/7Hze0ONd168JyoLCCx18bngbvsV2BSajYQ1aBzlNk0q0lYUWkLz+gHldJQbCuJfBW/
         bQEcZgIDINdb9K3Fsv1xNxbrT68z5o5vWIAMngFxes+PmGJV5DhXEAZfosYxfl6Un9tq
         c9ag==
X-Gm-Message-State: APuU4Z8qTaiflQEXGthuayXzwFNFQQnv0ZNiwyT5KUZ0d8L5VNyVYVWN
	L1XVapThx5xgBG837nwgZS+No3Z/bE484q/e2aqI73iedhz8SKODv4IP6aOqUjtM
X-Gm-Gg: AZFdTZdiw9CbEhSgq9BALwxk3aXaHteNs8/mODW4yyOriPf/9lJTaSIj7mbJG7jr9GV
	9fTuG8WhtT4y/rclJsrrqS1PBOe0jdPfrSgwMFvt4HSiA7GmwjahCtKiB95ich8R9g63ph8Bcw6
	248WJ1H7zGbnyjM40/AQv+UUpNXEhgVPPKoreOtNet5tlTb1675hJUkEb3/PHfrChnxvyrNug4N
	HKfwwjcrlXUS+9p+3jZqwouu2hb9daHgNQmKheM+BXGW5LLxojN4nnLdBCLIVZn59AQg2js2bTf
	53nBaJ/6wsGYkptqSSLLmbuFjX3ktaAEr+h0cuR786h5LWa9sjRoO5nQjnUboscUbVcZwf81iUZ
	V+xfBgGgrIrrdAduBbqKYf+INVrYjK8u+aJprH/U/Mmk3Jox2Dx1Lv0hfSO777u1ywKvbtp2h7O
	txy+9KKRPT8HFyTyrOo4h9rNrdjdM2puf29Qyvb32+3o0WqnyZgGAaBxbilNv2MKsqQ70j+WGf3
	IUuSS9hm4ZM7j5FWbGz152nZOPxkNYwnMrLIeQHOtYiJM/jSs3STrcwJD/1EkBSpcItCZwIPk6d
	bhr3Lo85MO+4R1nGbwfQLS5tkp777CvUDA==
X-Received: by 2002:a17:907:1ca4:b0:c55:5428:e6f3 with SMTP id a640c23a62f3a-c555428ea62mr234853366b.31.1796644948989;
        Mon, 07 Dec 2026 04:02:28 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:28 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 15/30] ARM: i.MX: use the symbolic coprocessor name in the lowlevel asm
Date: Mon,  7 Dec 2026 15:01:50 +0300
Message-ID: <20261207120205.1383217-16-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040232_074868_9210A5D9 
X-CRM114-Status: GOOD (  11.01  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  clang's integrated assembler rejects the numeric coprocessor
    number in mrc/mcr, while GNU as accepts both spellings: arch/arm/mach-imx/imx5.c:43:23:
    error: invalid operand for instruction 43 | __asm__ __volatile__("mrc 15,
    0, %0, c1, c0, 1":"=r"(r)); | ^ <inline asm>:1:6: note: instantiated into
    assembly here 1 | m [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:635 listed in]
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::635:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 5C612201CD8
X-Rspamd-Server: mx1
X-Stat-Signature: shpjgmzinbt7jk4h35eyyb8gb5g1jn9d

clang's integrated assembler rejects the numeric coprocessor number in
mrc/mcr, while GNU as accepts both spellings:

  arch/arm/mach-imx/imx5.c:43:23: error: invalid operand for instruction
   43 |  __asm__ __volatile__("mrc 15, 0, %0, c1, c0, 1":"=r"(r));
      |                          ^
  <inline asm>:1:6: note: instantiated into assembly here
      1 |         mrc 15, 0, r0, c1, c0, 1

This breaks every ARCH=arm LLVM=1 build that includes i.MX5 support,
multi_v7_defconfig among them.  Spell the coprocessor as p15, which both
assemblers understand; the emitted instruction and the resulting object
code under gcc are unchanged.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/mach-imx/imx5.c  | 10 +++++-----
 arch/arm/mach-imx/imx51.c |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm/mach-imx/imx5.c b/arch/arm/mach-imx/imx5.c
index 9a0f619650..1538fced94 100644
--- a/arch/arm/mach-imx/imx5.c
+++ b/arch/arm/mach-imx/imx5.c
@@ -40,14 +40,14 @@ void imx5_init_lowlevel(void)
 {
 	u32 r;
 
-	__asm__ __volatile__("mrc 15, 0, %0, c1, c0, 1":"=r"(r));
+	__asm__ __volatile__("mrc p15, 0, %0, c1, c0, 1" : "=r"(r));
 
 	if (r & (1 << 1))
 		return;
 
 	/* ARM errata ID #468414 */
 	r |= (1 << 5);    /* enable L1NEON bit */
-	__asm__ __volatile__("mcr 15, 0, %0, c1, c0, 1" : : "r"(r));
+	__asm__ __volatile__("mcr p15, 0, %0, c1, c0, 1" : : "r"(r));
 
         /* reconfigure L2 cache aux control reg */
 	r = 0xc0 |		/* tag RAM */
@@ -56,9 +56,9 @@ void imx5_init_lowlevel(void)
 		(1 << 23) |	/* disable write allocate combine */
 		(1 << 22);	/* disable write allocate */
 
-	__asm__ __volatile__("mcr 15, 1, %0, c9, c0, 2" : : "r"(r));
+	__asm__ __volatile__("mcr p15, 1, %0, c9, c0, 2" : : "r"(r));
 
-	__asm__ __volatile__("mrc 15, 0, %0, c1, c0, 1":"=r"(r));
+	__asm__ __volatile__("mrc p15, 0, %0, c1, c0, 1" : "=r"(r));
 	r |= 1 << 1; 	/* enable L2 cache */
-	__asm__ __volatile__("mcr 15, 0, %0, c1, c0, 1" : : "r"(r));
+	__asm__ __volatile__("mcr p15, 0, %0, c1, c0, 1" : : "r"(r));
 }
diff --git a/arch/arm/mach-imx/imx51.c b/arch/arm/mach-imx/imx51.c
index dd906020ad..5e142148c4 100644
--- a/arch/arm/mach-imx/imx51.c
+++ b/arch/arm/mach-imx/imx51.c
@@ -139,9 +139,9 @@ void imx51_init_lowlevel(unsigned int cpufreq_mhz)
 
 	/* disable write combine for TO 2 and lower revs */
 	if (rev < IMX_CHIP_REV_3_0) {
-		__asm__ __volatile__("mrc 15, 1, %0, c9, c0, 1":"=r"(r));
+		__asm__ __volatile__("mrc p15, 1, %0, c9, c0, 1" : "=r"(r));
 		r |= (1 << 25);
-		__asm__ __volatile__("mcr 15, 1, %0, c9, c0, 1" : : "r"(r));
+		__asm__ __volatile__("mcr p15, 1, %0, c9, c0, 1" : : "r"(r));
 	}
 
 	/* Gate of clocks to the peripherals first */
-- 
2.54.0



