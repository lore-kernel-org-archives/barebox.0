Delivery-date: Sun, 20 Dec 2026 20:33:55 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfL-00408O-2I
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:55 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 366A8205D0D
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QDZufVIp;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nazyzsWy;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795235; a=rsa-sha256;
	cv=none;
	b=SsKN4hMfm5ep+1I4xWIgdZVVye6u90BKWoDFmn+Yh467XgFosfPBwXECF0ZWLErEpwu3vz
	aCTZNNzBEP92mvCpXDq5iZVv4J0gh9YUsVIysfzmppzOhXllH9Np8DmLTisQ9ij7EDU1b0
	DZf3RSk3yUmEaPpRgVFDMqfBUbwLYMuJTQPY16vHJIdzfkyNWPrNaek01+K9rtlenZU4BV
	j+uI1qSo8aTNXuurMShFXQCWJVcfSyP+0xmDxD7Zr6+ZNRh0PIOq7b30zWPZ7CxMW/giHd
	y1YgsBmll+IEAZo1R0vPslk3DYXYpxXcF3GtDSS7muJw+u5ldPLDS6lH2GYTyw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QDZufVIp;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nazyzsWy;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795235;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=u/YRiKWwtCI0VH38wB5pSG/okRYdug07dtNLNS7lhgM=;
	b=LRVh5zcZwQn1sG8L4ZQnyGUTd3XIxRR6O0LRfaWCkAXXKI6oKUirJ1GGL+cg8QQKYR3Ur6
	7G+SbNeDGYNnJlIPAKqM6pqJYf8lFXmI2FIPQ6lFnTe/I59rwCRBxw7Kkz9EoXUISmIakK
	wODNseLRB7xaV4+gVei20xxFShDvxovePItELLCnwONcUM7gIjDyi+0/btMBz4/flHRH+Y
	TvEvrDYqRZown7QMm3B1yk9xL8wQBJ8OMXVKe2IQ+ptMKdyErggpgC6h8rGJTJU6+Pa+3M
	K2vbjLSe7aOqEdp9YJTRyTNd6Kgh2JCtME5zK/51xo6CJyFbgDiDMKyWZBMxUQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u/YRiKWwtCI0VH38wB5pSG/okRYdug07dtNLNS7lhgM=; b=QDZufVIpdZJ8jH
	DGSWzYenIMq6ignsqqeM9F0/4TrmqaTni88ejXY0aDWsOhWScl/8LddBhOp+NVfzUxpD0kaQLMbz0
	7l39zYv9nd80nIQoFeKRcPkNkUJKlVCa5yX34nir8lo4+fXJ/uzT5oWCv9VEpVRoPIXXI77v2NNrU
	wBtOiL6Gl7RcIpmXT9COevV/exAySFElU8axRP9CoiI1hBfJcs0vyMfJ8KmVvydtOmg0gbRbEqCJR
	BRX7mHRXN0gcbpfHTvQDmpkyDHvAZXRW3YkLjNKcaazxMhI83TaCyHnHDvaWT35OjOLZKN9LmrYC5
	edd0z92E4MoF8L3yE8Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeU-00000006jKN-15gn;
	Sun, 20 Dec 2026 19:33:02 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeR-00000006jH9-2YxL
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:00 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso1328567f8f.3
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795178; x=1798399978; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/YRiKWwtCI0VH38wB5pSG/okRYdug07dtNLNS7lhgM=;
        b=nazyzsWyTc4hvcJA7YunQG1EBLrkdf19K1TAv8jXK7hRdy8D+0EH125xyrTC6bA9HK
         jGGiYVAhbs1ga+D0Rw6QPS6x3joXiclJ2JuslKoIqYNHhvrZEjDZeD58kB7WnFzcooV6
         OJmmmhApCYX0TiKJkZq5GxjGctNafN9AUUYN7fjvkuPFMpnZjAAc65UWeyMqRvRV+ogb
         6cvt0I38nhExp+D2dt3uhzuoDbHutvcc5JFdzAK/z7AaWh5Nd6N91KPWW/J3dvlJWCJO
         pY+pU2e2bWsYlfppDpBZX1siN84bOww6sFTjr1Q5Ke1tGHVoZ402w3rfD7pC4bM44vsT
         /DfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795178; x=1798399978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u/YRiKWwtCI0VH38wB5pSG/okRYdug07dtNLNS7lhgM=;
        b=Nr7zHMd0hXo22Q3QC8z22YPvsiK7I5Xcc+JEs+dhtmsROms3k250C7UWO+cnEUI5SO
         adRneydoLPWzTp8kRXrYpEJlvn2kVTzv0NV6p0As0tOl8pLc4VthJejchfb8dOmmGtXh
         /e9kqjvXjVaADhnbT0NAD14h4VY9NJ4RoVNsT3Vcd2LihEouMGQI/9280Zo7588wGfV3
         wqWCC+JxG5YKyB4fyEW5+Zc+sJ3KqCpm50J7FLOgKeO0eN2haihJYgqPe9VV+AVgs9aA
         MFv1E7WmSSD2V1zqS+W4yBKORTeXqLvA7mxg+OUhSLFCHxk6sF/maxeXr8b4OBUv75fS
         2jeg==
X-Gm-Message-State: AB4q+uHmvKI3nCoqn6aiunBnwqvxyCmivzveopf9Z8CilDjruOdYb1Hx
	HhYRxqBnptc2q+cfxPQ7z10a6Ff5ebedg0wvCC9QatA6i+hQjSlg7rRoImyA0REs
X-Gm-Gg: AZFdTZesJG8aFcBPINLhm2dA4WT68UL6FS77GvrNtFVkvEhaSse6c8sPA5SzyMEuqkr
	eGxGh8IvIQkcJs6P7yRyZV9GpIBTyDX2nD59lGry8TWtpsoKHFIkkhhPOhXuhii4Tj775yb09+O
	fi2oTb+5R8Y2ffv8xr1SLKpD8ltHTrrPxURLlbP6xsQag8dIjPcg/CC5SDspJx49bHvluOgq4ET
	ezUUk3ws4HDvrg0WZ1brW7vlbyvUd3GrWMiiEx8who4jZTBeM31CgnNIGUtvl4wAu2tjFvyDl1p
	PFWb0ZeTTaLrEsWwjYuzV1wXNF4G2qo1aTawbL4uC47DBzmbAPt8fgapkjipfstDXlezNNjCx9P
	v8q5lJVm2zcYh63qRR30Z33JckiH/ib44NG9EWuUq2OfWgg08l07oQQzbtetEsP3u2VtNChlmAj
	XpnD12y4L0xZHzoQiyjM83vyyszFxwbtTuFfuFzZHvp6cbehBGrZaL4kGrjGUMCrjPYDPEfI8OO
	0I8gcAIBuRwodUzGaIi1X1nYLgMFhNoy3E7z38J3rRf14013NiXg8V7aBCPoDYgVfsKQ6shAWOm
	qDDePTe+U6gVcuQlrFUVvd2DIq71447rPVjdSAkjD00B202ngm5BUnFj45UjSTIhyPn6ztoOEo6
	SYt7t0d5DObXuUrhB7Buu+d4Zy478TYDnsA==
X-Received: by 2002:a5d:4f07:0:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4eee4ceabeamr7351648f8f.55.1797795177483;
        Sun, 20 Dec 2026 11:32:57 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:55 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 05/12] RISC-V: cpu: use tabs in dma.c
Date: Sun, 20 Dec 2026 22:32:35 +0300
Message-ID: <20261220193242.4121126-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113259_660009_20E11EBB 
X-CRM114-Status: UNSURE (   8.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  commit 467f5e1cc300 ("dma: return NULL on dma_alloc_coherent
    failure") introduced leading spaces where barebox uses tabs, which checkpatch
    reports as "code indent should use tabs where possible". Replace the spaces
    with tabs. No functional change. 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42a listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 366A8205D0D
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42a:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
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
X-Stat-Signature: xeh3qu1kp83xm5hitdu6uztw6syup5pj

commit 467f5e1cc300 ("dma: return NULL on dma_alloc_coherent failure")
introduced leading spaces where barebox uses tabs, which checkpatch
reports as "code indent should use tabs where possible".

Replace the spaces with tabs. No functional change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/cpu/dma.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/cpu/dma.c b/arch/riscv/cpu/dma.c
index fd4a907ff6..fcf48afecb 100644
--- a/arch/riscv/cpu/dma.c
+++ b/arch/riscv/cpu/dma.c
@@ -64,8 +64,8 @@ void arch_sync_dma_for_cpu(void *vaddr, size_t size,
 	unsigned long start = (unsigned long)vaddr;
 	unsigned long end = start + size;
 
-        if (dir != DMA_TO_DEVICE)
-                dma_ops->inv_range(start, end);
+	if (dir != DMA_TO_DEVICE)
+		dma_ops->inv_range(start, end);
 }
 
 void arch_sync_dma_for_device(void *vaddr, size_t size,
@@ -74,8 +74,8 @@ void arch_sync_dma_for_device(void *vaddr, size_t size,
 	unsigned long start = (unsigned long)vaddr;
 	unsigned long end = start + size;
 
-        if (dir == DMA_FROM_DEVICE)
-                dma_ops->inv_range(start, end);
-        else
-                dma_ops->flush_range(start, end);
+	if (dir == DMA_FROM_DEVICE)
+		dma_ops->inv_range(start, end);
+	else
+		dma_ops->flush_range(start, end);
 }
-- 
2.56.1



