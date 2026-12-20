Delivery-date: Sun, 20 Dec 2026 20:34:01 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfR-004095-19
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:34:01 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D37AA205CF6
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:34:00 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=v64Nr7wf;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="M3/BPrTx";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795241; a=rsa-sha256;
	cv=none;
	b=aR4J2SRXAZVbce2uHqYrTCDZVbpUy33pD8yxaeOUxiifHllQ1iMkVivo4ji4eVcwMpkISr
	anKcPnwhFdjUoSJEZ6lTVxadNIs2rVA8nyijQQKCyKl8p2wN7JUnygRHEGCVxJys9YugOD
	Id1sKbgX8Rs+gMe/0CROgp7MXL8H/zErc5TyrF7QpGwGc45wCBt2mwwtWDThsHIgEFjEM5
	FbosDS8OFaKiwfWPxw5wnDqFZ/FOZ4MtClbBmfXqO6QqvGbM912dGq2l2udcyreyfGPXm+
	pwynQ0JO+rC+FS1QsWKdeZpJfEqNZ2shgrE+obez5+T/oEA/CKzMLSZGj6z/sw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=v64Nr7wf;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="M3/BPrTx";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795241;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=W5J5jMcTrFqsgLyanQSjrcUOlYaEOrTLI8XMEtI0s5Y=;
	b=VP4foTKIFn4MQUVtf0vxTSoymPm7awLIwth0r8Sq9ynWIBDuqJmiqT/g1hs5vk1/hMO8KQ
	SH8W50Gu5ye2mpN/nt/k33JgPhtaBH22QnBP7esBH3sigg4KEsnL+CMgg1ihwpUky2Acd8
	+c9HitKpDqWFFx465JBVBy0d/Epi2NKyXQp271nDBvACwd0oAzsUyJRIVWx1uw8U+CfBxo
	1+FthcbBE3jT2A+cz6AeDVTBB4PejSYKOeJCjtPK5f0fI7X5CrmL4ulepYSSmhoNsGf3gJ
	VZRK97zD36zWIrlugz5dfGTOmxkUZZPK0NWubDt0ohvO8wNAGYDMDH19nk0Qlw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W5J5jMcTrFqsgLyanQSjrcUOlYaEOrTLI8XMEtI0s5Y=; b=v64Nr7wfl6SNoB
	xongx8M43mVNoBuN6cnqWU0mRfQfyOVWgp7pqMI1tWzglCmv7kZ3s7Ku3vZ8lfTslljStqM+xqyMX
	HHjGBQt8QhcUFNw+QMaCLnU/H0kuPDMoWrof0x1E8mXcfJxNvjfdoWRz/apQEryieAV1c7oIaTqk1
	Sk2zv19kg9AryCcmiWOWgtNZbfud3MIsaRCQVtdPaZZ8goYS22Zs41wy3AQU2w6LMve8jgQewbzrL
	B+oD/FkwuiazmF7sQ9TCDx+faHR1FURuf2alz0iAz/J1zm9Ny8oNHdzcAyFkZzvuZsAnU9/S+0QgY
	CydaSVenbZ00DYdsPRKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeX-00000006jPm-4BXA;
	Sun, 20 Dec 2026 19:33:06 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeV-00000006jKq-2tQg
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:04 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4efdb556955so83336f8f.3
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795182; x=1798399982; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5J5jMcTrFqsgLyanQSjrcUOlYaEOrTLI8XMEtI0s5Y=;
        b=M3/BPrTxnrQP0VJhbfGGnCIaORZObxa4n7oEBc5iizmGHNUhwMcrzt3lUuIq1l+eFm
         L5H1wz/j7sudjJUDxuk9pb5vnHYNNln0UdmjByB6vuKjy1V0suB7m2goSwl5Wu+Qo5/B
         PRR72srK6F5v24pS9ggB+INx9H2ptCApo62+iO7sd77FnXhzN1ylAssnn2uNsORDg7FQ
         B7kW5A6I+vednUN2UsLOaqeyz80UD6k4QnM8CqKKRS3HfOjNjQxSWTvNbeSd7EFj3/m0
         XeudV5ljJh/XewrIyq48TtkAuwqpoIR2Lx9yDudYaov9wigSOz4RAUWk3onkH19wlXLM
         LMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795182; x=1798399982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5J5jMcTrFqsgLyanQSjrcUOlYaEOrTLI8XMEtI0s5Y=;
        b=u5g5nMw4/ylwpef08RLUI+C/SOUfj61c4OpJYAQbFGmRNNfQKciwIFxr53eBKY7PTu
         Sullgqynp+U5T7rG25dA35waMiOnxdpQqXFAA+JPoV32cdlM1cnKzU5h2HTl00hNAOSm
         MfBMyqq504rdZxqT1okMmISuJMGvA4Z3AOXX+ZOP10/vv6pqLuaI0P1uLG+Vf1w56iHz
         kpm/Ib5wX/XDi9UTK/AYIeNl+ZimhiASvdrlrFTiGmsgMHH4UR12Ir9yFH3AjKmeSSgl
         dR6xLXj8ulpURxFeU4ulQeBj/hLVqizrjaoB9JT9FyIggGZqLyOdklLJqttehiHSMeOy
         BoaQ==
X-Gm-Message-State: AB4q+uHkCyT5ryWmMD4ewZkowg4arArQ0et5nzCdw3h/B4gUUc3viv19
	LCdOGl+NI3w58AoBZKAUWqcFGMUmzbw2gZmv7l9DIo8vcQNJ/LaZkO9bUY24WFkv
X-Gm-Gg: AZFdTZfIkCIFtBaDTKhdGrRswBrTF7jXxEVhBKfCY2JD+8mTl+7FxjgipS4aXFbvQ9P
	cvXS82hrfqgOjYJT1lQfaPybR7MeB8LOKiC8o9Rj3GenmYECKqFhAFl6OZvaHk+3auvehcg9QhA
	XBtXu6bMSAk4E6gr2/amHISjbxlf3kB2XLp7mgq1+dB4w3z4dKw0x9h6XritwlqFrUxs4lquEP5
	V24Tf+DCN/zO1PYkw7q/dfvh0YRkRprZP6Tepkh2+Q1chg1Y9mqvbrHyC1QCZMdAq0aSC29epKd
	UXNTTzPOuAOq+6sP/SfbAlbSSC3lnNDM7M3h1neEStE6qnxabnoKXYaWUh5Ye/zDLWkfcdpNUd1
	rQ+POTvB4vq1EIVBphA8QtXi/3vNOALaeqWv5OzLH0KeIiix8sYDHVEz5bP/7kYwyCcRY5B7wdE
	fgyf2FDWzGFvk5vElY8fcORDQb27zv4wzI+rIBeR1MhDp0sdDVbvQMM6UdJYUjQriphx3b8JZvA
	yMFkW/X/vsDKyVfb2DaAv89ZatkgZaOGrdY2qvDtmX9iiq43pM5pDEQz0e5gddsJmoUiqlC9ut+
	VvcIxyRgTV6URHPVT2iAIW/4OqQ4bicZLlZeVbUtewWVnXFiGtrQnaQz6TeMUMpAvjfrHRU2Hc7
	3V8WH88YxZu47
X-Received: by 2002:a5d:5946:0:b0:4ed:305e:2744 with SMTP id ffacd0b85a97d-4eee294ecc3mr4820106f8f.47.1797795181714;
        Sun, 20 Dec 2026 11:33:01 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:33:01 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 08/12] RISC-V: cpu: mmu: fix declaration after statement warning
Date: Sun, 20 Dec 2026 22:32:38 +0300
Message-ID: <20261220193242.4121126-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113303_746202_294526AF 
X-CRM114-Status: UNSURE (   9.58  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  checkpatch reports "Missing a blank line after declarations"
    for the new_pte local in walk_pgtable(): it is initialised in its declaration,
    which follows the new_table declaration. Declare it together [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:432 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: D37AA205CF6
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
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
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::432:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: nu4qi4jpjn34jzu7csp9umn14s9np393

checkpatch reports "Missing a blank line after declarations" for the
new_pte local in walk_pgtable(): it is initialised in its declaration,
which follows the new_table declaration. Declare it together with
new_table and assign the value afterwards.

No functional change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/cpu/mmu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/cpu/mmu.c b/arch/riscv/cpu/mmu.c
index 38120782ab..d77840e66e 100644
--- a/arch/riscv/cpu/mmu.c
+++ b/arch/riscv/cpu/mmu.c
@@ -173,7 +173,9 @@ static pte_t *walk_pgtable(unsigned long addr, int target_level)
 		if (!(*pte & PTE_V)) {
 			/* Entry not valid - allocate new page table */
 			pte_t *new_table = alloc_pte();
-			pte_t new_pte = ((unsigned long)new_table >> RISCV_PGSHIFT) << PTE_PPN_SHIFT;
+			pte_t new_pte;
+
+			new_pte = ((unsigned long)new_table >> RISCV_PGSHIFT) << PTE_PPN_SHIFT;
 			new_pte |= PTE_V;
 			*pte = new_pte;
 			table = new_table;
-- 
2.56.1



