Delivery-date: Sun, 20 Dec 2026 20:34:08 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfY-0040A0-31
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:34:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 62842205CF5
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:34:08 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fMf2NXi9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rvUwTPjW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795248; a=rsa-sha256;
	cv=none;
	b=VtTUrNnn4/eufS7O+A2IKUSNjlryQ5f0odAZw/e0pIXEkuoKoU/D51+4GboLUJeNJuGP6B
	PsfsSH9vXagHphkAO7lVwujTvv6uX2BcdLjO4sexfQZGjAf/f3xlvpCilpGj4aL3rIp1QN
	7LizZfMxtFCIZSIIv6509S2gUCVAZC7dJ1kgB15iVeBLhmpblzgeWiaHAnVAX3BlCUnT3O
	YfTcr6c+UJemIlfl67P0JxrmmXcdA3Q5BgrqjshpqiENS8/rzwESjJikm5cZyJpOouoUMc
	zyFrH7QdIRQ3g1t5NV6WdnR5ghxLlYpRDLrAPpvc+LiBhiCGeYGHeuAup7oVUA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fMf2NXi9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rvUwTPjW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795248;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=sxLQjrsF9/E1BEc1ddlyGQkpd5xT/CPoBTY7j1BBFts=;
	b=J7CYpzvWu/Or0a8IyR6eTTqy3+wQrUQpNJXrZyxxmGgPFYj+LUkNtrHRihnO6VmB7khBOc
	saABxOgBmHeGSqgXccl7/IX9GDHRPxV+Mu6nfzYEd4Wst757w1UcYPOUzsbq+v7TNeal66
	0pyQwuANpfF0jx4LK50B4LSiLqnmwaSZIT6BcN5FG1fDRG0qfoUrIFODOFMVyh/9Tlw2si
	Ok49H2t4qq7XInzR95p9bxQbZRkgamT84yk160rUE/nVGotKGER8Jh8PgdyzH40Z0yQLpE
	A9TfI03/mWcZaYTUWouujaeglYNQBhhnvOriBhS/q5/FRNQjK2AupDBufehcMQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sxLQjrsF9/E1BEc1ddlyGQkpd5xT/CPoBTY7j1BBFts=; b=fMf2NXi9Y+k5vQ
	UfXuiI2w3wSGNmmW5bIMzkYALp3PvLv7S2EycKL9V1pvrmB5vQaiVGjuHIhktFoIczTi7AnxGauLY
	rm/SA5rFXSoicf3+1s8xh9S0kqnq067M9VTBr2FSsLmxLhqZRVHyemQhPgBsaF7IynQkuwg4+HG9E
	5ZkH6rIv4VA3gCpN+MCE+iLfoh3fyBV6wCcuwwpBP40sQT2ScIof0JrPfEGzO++csRfGwShvnbhVf
	FPuQR6eF/mOUHP2BcH7SzWkGdUOhYPo2A1mp1Ki/7QuTKcKH8f0vaoGwJ9c8dCnJ4aMe42V9ZVcIg
	lEPdx7D/siDeXTAcHcYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMef-00000006jW4-2GqN;
	Sun, 20 Dec 2026 19:33:13 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMea-00000006jSH-2sLI
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:11 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2310663f8f.2
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795187; x=1798399987; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxLQjrsF9/E1BEc1ddlyGQkpd5xT/CPoBTY7j1BBFts=;
        b=rvUwTPjWHkFjXq/u4bmT3c5/OFvX4n4MdywGlpFLV1DTrqHei24KneG7CHPHjzjzAt
         xVrXZaFRigPJmG8T6NUW2guEf4bjq+u39r0qyv1pldBKu3D5dC5cnzviStDAPICW0o/n
         0tSfh2dlmHAW50c7tCe9THOslEqNZXmADeql0sDolHjQFPx2Wepm+OGTVmMfaajlpI6N
         fdCAF7jiB80PuB7f6X+v2XSGE3/sXzNTEl0Uipak4FXcGnnUZcNwoiJfaRmzzTmtxRlG
         2WZuoWCkDGclroMHJ7cKsK0f+097Xnq1O2QMKJ/ZmipKtI0LLe01fdmECDXsby1aHrg9
         uPSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795187; x=1798399987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sxLQjrsF9/E1BEc1ddlyGQkpd5xT/CPoBTY7j1BBFts=;
        b=F1WZuxDA288ljrq6/jCbaeDIyrM5Dz7qHT23V0NcIpDtr4K1S2bMHhwEt97+19FfXv
         //MLHHwwgUQVf4OW+bu1JmOEBb3CAeLUvvYhALFbSQfSDx5WCjaCVagGVngMkECglK/5
         HVzzBMhmRiAssXsLdf/rQn/UIwhYzJBPrqMahbXhmJPfuBr+kOAkJMJno+GUqKT89aBR
         s3uGER7pgfSFuPfnf34auGM5BfccsKFvMW+eamruElAWvDhsRcAVzpc7XQif+fuGIAI0
         AbABjW4qnwUQdS3CDXXp911EEMmsWkz8Vl9MNgCYtpECXrGGUKri9LHKo60hSBBA9qzl
         ER+g==
X-Gm-Message-State: AB4q+uER3FuZZ23HWsEgQTwOXc9jKm25banuRVKA7AAHXDCxkAGDqhAq
	oWHmlfwl1dVhZ9bJJsW4/50mCgnLNb9V4iAD+oFIAS2AeMIaCeEwHDQdp+rRe970
X-Gm-Gg: AZFdTZcoja+mMcMYD1e3AANubdI87LPeDMvBV8e1wiR/OHOnqevsV7TJKDz6mpkxo/q
	zpvEfYy68Wuw6cfGNCkMgITVGvWREtoQ+RdW4BhT6s8KBrD+odLG/vaZfRlYpfXgWciSK0wBURe
	QEUJoY3p2ZdfJJXkS8nfzL24wrK4qqG1M7AguHVu7A6HcXKvpWzqR08HRqWaQaJkjoNdoLBmYYA
	7DcmxoMYmuQ46CoFGFMjtHOyMvW140Duo2e/NCCFnGJQwnmWEZJj/DDrQ2dPsiak5WGmFjiIUqc
	nwmsefh0iBd0QKkEcm/44vtvmQQBbNJevAuBN0LjIvUpV1zpXbiP8bVQCD0paBvd2Trs4byVPSv
	Vb/sCnmFK1vvuU7OlRJomLCi8KJrfHkVcw8QzC041uAG+MBTBKGbqSTKwvf0sHBR0FM0nAIYr1w
	c1+kEqaRSUbQyoUMQO9f9RtGx8C66K250SiweyRGK40Xu5XQYnkUCBatH2Wt+9uy5bRToeA8GmH
	XTHajJVD4ezurqlaNkGmyXqWTt3x4h3ohQgtgLOLBxmBFgOXjpGwyCO9Q75VFCXMY2c2ka5lPlR
	piiVwZqY37Kr2EoqSRPMQTUARpkz5BUPDgHsIzINBdjy0wZQT+HW61rvGvOGyd0NgOwAD/yBuBb
	xd2fM3SkFa5XY
X-Received: by 2002:a05:6000:2283:b0:4ee:754d:616b with SMTP id ffacd0b85a97d-4eee17f5c45mr8470761f8f.22.1797795187005;
        Sun, 20 Dec 2026 11:33:07 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:33:05 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 11/12] RISC-V: add a QEMU test for rv64i_mmu_defconfig
Date: Sun, 20 Dec 2026 22:32:41 +0300
Message-ID: <20261220193242.4121126-12-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113308_926157_11E7116F 
X-CRM114-Status: GOOD (  12.04  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  rv64i_mmu_defconfig enables CONFIG_MMU, which builds the page
    table code in cpu/mmu.c and exercises pbl_mmu_setup_from_elf(). The defconfig
    is compiled by the build-defconfigs workflow, but no runtime [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:431 listed in]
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
X-Rspamd-Queue-Id: 62842205CF5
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::431:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: moa75go4a8u8gmjs1rja8a57psnayhzf

rv64i_mmu_defconfig enables CONFIG_MMU, which builds the page table code
in cpu/mmu.c and exercises pbl_mmu_setup_from_elf(). The defconfig is
compiled by the build-defconfigs workflow, but no runtime test ever
boots an image with the MMU enabled, so a broken page table setup would
only show up on hardware.

QEMU virt with an S-mode payload is enough: the image runs under virtual
memory, so a wrong PTE or a missing mapping fails the boot immediately.
Add the test next to the existing rv64i_defconfig one, which it mirrors
apart from the config name.

The test is not hooked into the CI matrix yet.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 .../qemu-virt64@rv64i_mmu_defconfig.yaml      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 test/riscv/qemu-virt64@rv64i_mmu_defconfig.yaml

diff --git a/test/riscv/qemu-virt64@rv64i_mmu_defconfig.yaml b/test/riscv/qemu-virt64@rv64i_mmu_defconfig.yaml
new file mode 100644
index 0000000000..8726e4b9a2
--- /dev/null
+++ b/test/riscv/qemu-virt64@rv64i_mmu_defconfig.yaml
@@ -0,0 +1,23 @@
+targets:
+  main:
+    drivers:
+      QEMUDriver:
+        qemu_bin: qemu-system-riscv64
+        machine: virt
+        cpu: rv64
+        memory: 256M
+        kernel: barebox-dt-2nd.img
+        display: qemu-default
+      BareboxDriver:
+        prompt: 'barebox@[^:]+:[^ ]+ '
+        bootstring: 'commandline:'
+      BareboxTestStrategy: {}
+    features:
+      - virtio-mmio
+      - network
+      - barebox-state
+      - testfs
+images:
+  barebox-dt-2nd.img: !template "$LG_BUILDDIR/images/barebox-dt-2nd.img"
+imports:
+  -  ../strategy.py
-- 
2.56.1



