Delivery-date: Mon, 14 Dec 2026 14:16:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd5vH-001tp0-1A
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 14:16:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CAF6120216D
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 14:16:58 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=iDAAL9dK;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=A6ZhPt5I;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797254219;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=xYzKpGD3WWxN1ppwBewgIYN1SxquHTJlyMmVNEka2qo=;
	b=DsJmA3EXsJb2wHMeQGRkISwANrFry3YApWaeHkCdy6UjTjBma2PXO06ArKW3fPSN+K3JgB
	deQeEfTmIXVkFh9PdAe9Dg1TDun/GgPi1NFDZp5yFJOvSbqNrAz94sAqeNi0+yeoR0qB6z
	+EruADZXiscMuweZ0HLENmikH9UVLM8uE9ATgZagALFWbVOZ4/ZKKBcHtG4Dme4TuKKI/r
	lVFywhPVrTyqcHAGeH+U5EamS2Jbp5jG9gksIH059dmBr4d8H5g7t8s3NxaNHF434Idawz
	+6WCvd2/x5W/De7AwIAyMWwNZomp1yLkLZ3SQO9vZck4KS7jP2bDAXcgVtCb0w==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=iDAAL9dK;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=A6ZhPt5I;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797254219; a=rsa-sha256;
	cv=pass;
	b=RmtTc1wwuDt7j3glanRgF3vEsNssVYSyuoT+cXDsljJ2l9k30L4KqwZ3SSftgWBvlRtvEz
	7ONFK0Rh9DT3HcZkeZeIXBaQRsRxzcKMQkf6Gr+4VHx6RJfLx9jvvtgt7QBxbZm5tqsvf/
	ulzIC0q8LSJkrAMbsbWi08TtQOmp7coVqPaqZ97RWevZw1JDQxunqj/4WButmiwmXn+I+6
	AvCHg8Od7udW4kCsF+uPMmhypfDPA4sQA3JFt7Yw71QUsHautb4pUBmfleemXiJ9wt0WGO
	u7k5BEJ3Ckfyxi036qswRn/T/3FSIjtIb6yKYSRgpe2aLBlKe2+cBkXm1wjj0Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xYzKpGD3WWxN1ppwBewgIYN1SxquHTJlyMmVNEka2qo=; b=iDAAL9dKnniXD6LV6ZVo1/OuU0
	n4JESpBuPFP7aYoOxqz3c58+vAW0ASke0muuxp+XvsiyNGzOK7Tl817c577dBS54+QYJa69Qjg2gd
	u71kznZfKg2wyCp2fi/4KHQbd8+NHw0WlMO4Gpfv9z2bTUT0yGsFe+kCAJdHfd0yUs78Y7fWPo+zk
	TR1lpuYWMrhLFP0Mpf5PtFLoLF2UX+bk5l7ytiysVZ+Gt9Zs9+EYW2sBT8kQur7Dk+a80pqA3Yxh9
	nR9dK/clZR9+jvCgRVGp9ZovaqMJzeu3V2UjoXMEGEr8q7WvBHMdJjZdEkxMgl2JvLOCkPnsX/Xdf
	G6OmdozA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5uC-00000007drP-2FcH;
	Mon, 14 Dec 2026 13:15:52 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5u9-00000007dqF-1x9h
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 13:15:51 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9521A201ACE;
	Mon, 14 Dec 2026 14:15:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797254145;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xYzKpGD3WWxN1ppwBewgIYN1SxquHTJlyMmVNEka2qo=;
	b=A6ZhPt5ITzpk3dXtAY+jslwb4T76kt7QaqXgMUjDTolA/QOlVU9YKSa03ckHJKwQZALt0I
	YE6l/krvRtxqMJKiyKXCn7rh0tid4OsD+0WD4xywv6Fu2DTr88AUBzIMBRegyI7kOgNuL2
	2L4nrxvRLijGwttoqqJvJmJgKoR97uvhZkjEjSxyEZls5iwfSLR8jagYM36shyrW/Mo1jr
	AJGNGNahTs4QLb+R7LdL2uw84AIBZsfF5Rm7Awe4KWVvjvDKBOFSL42CKnGola4v08mhso
	K9iQjZrYJL5Yruhx8k4qZMibtNL1rP8j5WQPUCY3LQt0hOsYc6L0L41paYmdcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797254145;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xYzKpGD3WWxN1ppwBewgIYN1SxquHTJlyMmVNEka2qo=;
	b=bT9+RBgA5WBzWpAw8RRyqlNqP4jaoQiPpeBWrjyOZ6hGJqMSFyoC5rAxnc/3UvwJKGk8EG
	6t3HvzN7XWDwSzt0Wr7iD2HJVRS0LfNWqSlNVcXTNjRI42qw4ltUKlPQJOjq74YV5PRBep
	FLNQicqJcuqbrXRA98nSsMi1AkI7SuXzw/RML9oQQTLJVeq5O4bXjdZM+zumbgx4ce+0O+
	d7sHT6GBYX+Q9VFuWy+oUwvYfB8xR/CIfT9ujVdDdTeKAjR46Aew3vjBLRnBfpckquw0h+
	aQwWgYa+cd9b5eqLnnvdwGmwKnWhCl8ZiwIb+qkpPcsaUfMVCDqOaePhEG0FvQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797254145; a=rsa-sha256;
	cv=none;
	b=BVRawwptyOlSp3NjhH7bKC6bERMjY61eZufxRLi+92txk/SDquY9+LBPcFLHdtLO+D2ZkE
	5Rl5f6mflyvQcLqweLgZhR2BhksTfEKiKFCgt5+zGTscRGWZD1M2BbjRE2RyQBUGBdkF7C
	7WTAGTYowTjZShh0cPUOocPcngl2uehSgXyWYKr2rh4miuFomYaZhox7R4+S2SpmYksPuQ
	j8+mMXzpzPuteGQzN/kdLGHgvjZgyT4Z3i0OGNTJ3mf/9qIiEKG8apJct7oOc/YVyeLnNe
	Y65lves7jbqA+EXXqZ7T5fpQDnpks/5w9wekVwqtK6yEAo4wQl63FpIk/Ad+Pg==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Mon, 14 Dec 2026 14:15:41 +0100
Subject: [PATCH] x86: efi: define _end for kallsyms
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-v2026-11-0-topic-x86-kallsyms-v1-1-bafd1c4cd27a@pengutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm1CJ2QkXsW4gE7BKgKZAoEQ7
 u6gu/82fweTqGJwy3aIsqjp0CfQJQN+Vn0rqCEZXO48OSpwOQuJMMdpGJVxLT2+q66z7WNY+kD
 EgcXxFdJjjNLo+vvfH3/bXL+Ep3MKx/EFtXWuKoEAAAA=
X-Change-ID: 20261214-v2026-11-0-topic-x86-kallsyms-86d11cdce2c7
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1650;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=6CVcLfAJ2wVNWa6lC+t8l6+jR6klUeb8FcieHjJRR5c=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7b8G8ZHfkvflL2Yusn8jYXdtr0uL2adn+Fz8Zn7OsZzP
 wy47/FM6ChlYRDjYpAVU2RRWVjBJ+rxwTNymggXzBxWJpAhDFycAjARjjaGPxzr/6wVSl10aMUp
 lg+MvXlha64ucVsSNC3reEuMauNFrlqG/2kMeYX3zgmyCN+VqlG8n6r9e7fH7x+rl/uLMfeXmFr
 s5gUA
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051549_668938_5D2E665B 
X-CRM114-Status: UNSURE (   7.33  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  With CONFIG_KALLSYMS, the x86 EFI build fails to link: kallsyms.c:(.text+0xf8):
    undefined reference to `_end' is_kernel_text() in common/kallsyms.c checks
    addresses against _stext and _end, but only _stext is defined by the linker
    scripts of the x86 EFI payload; the ARM and RISC-V ones define _end at the
    end [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Rspamd-Queue-Id: CAF6120216D
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 79ufqhw1r9oferx9fygpcq6685cfc4wk

With CONFIG_KALLSYMS, the x86 EFI build fails to link:

  kallsyms.c:(.text+0xf8): undefined reference to `_end'

is_kernel_text() in common/kallsyms.c checks addresses against _stext
and _end, but only _stext is defined by the linker scripts of the x86
EFI payload; the ARM and RISC-V ones define _end at the end of the
image.

Define _end behind the last section of the image, .dynstr, in both
the x86_64 and the ia32 linker script.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
 arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf_ia32_efi.lds.S
index 0a3b6ef947..5d34957b36 100644
--- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
+++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
@@ -79,6 +79,7 @@ SECTIONS
 	.dynsym : { *(.dynsym) }
 	. = ALIGN(4096);
 	.dynstr : { *(.dynstr) }
+	_end = .;
 	. = ALIGN(4096);
 	/DISCARD/ :
 	{
diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
index ed2ddd5248..b7252cd297 100644
--- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
+++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
@@ -74,6 +74,7 @@ SECTIONS
 	.dynsym : { *(.dynsym) }
 	. = ALIGN(4096);
 	.dynstr : { *(.dynstr) }
+	_end = .;
 	. = ALIGN(4096);
 	.ignored.reloc : {
 		*(.rela.reloc)

---
base-commit: fada7766edf96c47eabf554373b055d77b2188ed
change-id: 20261214-v2026-11-0-topic-x86-kallsyms-86d11cdce2c7

Best regards,
--  
Steffen Trumtrar <s.trumtrar@pengutronix.de>



