Delivery-date: Tue, 01 Dec 2026 11:11:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYKpj-005BDe-07
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:11:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 71C80201911
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:11:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TNwHKpWN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aJ0wnpft;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796119894;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=DoWBEs6s9T+sZRzsp7VE2m1GZFF/Iy9ANRDcF22DM/M=;
	b=PBD2jxWDuV4MFCa3lj3xyKyK5Pkxae9pfa8l8W5IGAyB8hRhhTaG3ADyHKgFW7XdhFYdo6
	FJTN24xuN4r3BEPuQtuF2wb5PJZb9o3rFkq/TU/DOanz4cIgF0gbsepiu518pFOfizAKTM
	a4PYdV4N2pe8UMj3oe55AGmE57oJHp3kRGFWXdxnQDLWsGBUOn8UZyUtLu3XQMCTihJLlv
	mwRZPXeuvVM+8X3ljjhNnlW3OsoOoHcWfO35O2WjVtcPT4cLVk0j4krDUvmYg/E4ORduz9
	SiskNQrqFpNJv55kOHK5R6ZzgoN2zlPvTxxpzNTAFd/beOydMzA8mVLo5EczjQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TNwHKpWN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aJ0wnpft;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796119894; a=rsa-sha256;
	cv=none;
	b=MlvXj2L6qqdfprHXBGqjKWPbavbHURN1xQjOjbhJRRJV3LUxpWw61jJYfGcYuKWoSwdzfc
	1Cd9Q7cjl40/y9h1kGs27FO/wYJSALYMNDsfrLDtopTNNWpvl3l3j7XqbEhFUXZHxPKOpe
	IC3q1FcwACw+XKeOvXsPWCU8eLMlD3wIYAk5jzUh61e7x0Y8yKwaf4KoSHHzuA+zHCak7o
	QJUtIVNkUn4bmhFXy42Y4cg23rEKiTL52gm/oWi3sgqaq41hkWS2luagJS38KJ13FbOlxM
	nGdNLO1qSnskxKmXUh0Q8+phVgsOeWoo5GLwHYUmZbaUUMDBZpPGCa6vcHF6/A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DoWBEs6s9T+sZRzsp7VE2m1GZFF/Iy9ANRDcF22DM/M=; b=TNwHKpWNNNlJQh1e5/mBp9Dklw
	18QWkBge0N33TkvwYK77/SfHMx4l8nVfelyXR3TkgtOMlQ3iflfPmFIoMo3fUWp82ffKD85O2B+WP
	GSIyIidgtuvOdvifuWYu1IcDv9oUVKT8PzrH6qSJypJojcbEq0ufgMbGNe6p9dDOVDJxVFnm6s3wy
	SQP0DHQ3OYRKaT3PPWxiGGpC4RN04sA6Ov+CCypUv//k24+xTIEhKfzE9uVKOe+fzWZ/44v3+aH22
	M2geF1ANXd0hcKz5wd03Ca738Sfv4fuCYJOGQZ0U2RnL3123OFWOHpzAXNnLQYMYJ5+jdQaZlMUBE
	J1dvwzNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJrX-000000079Jl-35yf;
	Tue, 01 Dec 2026 09:09:23 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJrR-000000079GB-1xuf
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 09:09:22 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6811821f8f.3
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 01:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116155; x=1796720955; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DoWBEs6s9T+sZRzsp7VE2m1GZFF/Iy9ANRDcF22DM/M=;
        b=aJ0wnpftp4A0e2T+3vbu30bcBzRXuNGvQQnsaTTY9FGlp198wmuiymyXW8KFQY1l1u
         z98VUYvmks9TTfdu29xUzG3lJSW9HwqZ7Xk4QnLrKTPAbPwMVfbIFlGWwhSW0oCyn0KK
         pCh3AmeIUffwFjsfazsBoZiKvrvhpnK8+dWDA/OiUv7LB1Yljv38RkbD8PWi3ZKfK/AN
         XBUm+s6GehFuX2aC4LOepFbY4HAEtjJdLc11HunggCFYEyiyaqDXiB/ZK2yqGjHIDZ21
         u6KUoI6q/lBHLnxobUbYGvugXlviihKyOjPPSHu8Fug+gktHE4kq4TisWzdp0NPSJDv2
         FnHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116155; x=1796720955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DoWBEs6s9T+sZRzsp7VE2m1GZFF/Iy9ANRDcF22DM/M=;
        b=pSxI8jmcFHbRmEVLtp5JArTHbpNuCGJqtYrEuwR0r3xltu+Bfc1P2hg+XFZ4dEz/uO
         ssZ3ocazmwdslGXOa0WkjlbbcpalFveRRptfkq2jsjZ7W3EiFqcwRVN0QBaXs72QGl/y
         VJmbY1dokoF5Ddi10qGQDbcu9w4dGUlj6KneYpeLk+eHvWuzTOnzFDDnnAIT1mW5ZaIg
         zf1Evdcqnirfd4Hi4iVAMY9/gUOr4QGrQQXccHUJ+Ehi5yzQ7yRUa3H/cXSwamf+Sfyy
         FHZrfFn202Frr1/ykRE0SpCp7mpdVUoecrlgOlXYWzhrzajtEwfcF2IzYWhpTAPaIr6E
         o16g==
X-Gm-Message-State: APuU4Z+ecMb50KZQRMu4i83n9+kRoDGYtkGCkRPtvkWE59jXrIRXjWX0
	KSq4EIdZrMBcvTh+/O02/sdtvrrt7jzXD13IGsNDHV+1PgFHF0XuWVYqtV1y4VmmowE=
X-Gm-Gg: AZFdTZddJv8PjUOXUPBkl5dFZwgQhAWAQrfDfxG5HiUh9BL1Pr+BJkzM3ctSK4fqF75
	2CnTIkgoe57CsEh1cGUWPdV6iiQpVJ/XQA1Qt7Um2Wy4/05v1XDwFzRp9naM0H4/AGvbfGZC+zX
	27qaVCkUz48I+RmJNmjlNwGJQGcJDJ0fK1qC7H6Cji64K+1MZurVNDSkhsB2c3L73yY+s376hgN
	gRt57z6XI4/gTlBuXPO2LhCtHDPt/NhuM+QZo9REzKxKOE1eErcF1jgVLwfYP7pniuI5m9n9BMH
	kZ6eH9+K0AAIbWsJnT/7vFrRUPFqk9R5GyJ8j8OJYyoKx5jftPtspsHubjBQcn2XqrDc2bfqpUK
	VvPEcqxkhJID411yprZteqUb7R8dz+q+Xfurb4fTefhF7OiPblIQEcgBdB4CFkyxKQOe7IGjKSZ
	QUNYXEYhFDzEpUXNwhJPt6sInzLe5TWEdPn0rMJshAGZWZ8zCQsCYT0eFyvTC6uACxm886WsYF0
	J9MWraPYWORJuvF4lS935dE+j4SHmBNTCKJWr1FiMqNI4frtnM2zlPVd4iLekyAv0m4KVRp/XPl
	QoW/oZlbWfJ2419KEQHktPImEepODpxQRBnMa4sOZXav5xb5OjFpJBkbQBXA
X-Received: by 2002:a05:6000:2c04:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ad269975e8mr77262657f8f.39.1796116155392;
        Tue, 01 Dec 2026 01:09:15 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm69990527f8f.40.2026.12.01.01.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:09:14 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] x86: define _end in the EFI linker scripts
Date: Tue,  1 Dec 2026 12:09:11 +0300
Message-ID: <20261201090911.125085-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_010919_800978_6EF702E8 
X-CRM114-Status: UNSURE (   9.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  common/kallsyms.c uses _end as the fallback symbol end for
    the last symbol in the kallsyms table, and the X86 architecture selects HAS_KALLSYMS
    unconditionally. The x86 EFI linker scripts, however, on [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42f listed in]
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
X-Stat-Signature: dortz997twm87oqkubnk8g9ne94mez99
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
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
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42f:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 71C80201911

common/kallsyms.c uses _end as the fallback symbol end for the last
symbol in the kallsyms table, and the X86 architecture selects
HAS_KALLSYMS unconditionally. The x86 EFI linker scripts, however, only
define __bss_stop and _edata, so any x86_64 build with CONFIG_KALLSYMS
enabled fails to link:

  ld: common/kallsyms.o: in function `get_symbol_pos':
  kallsyms.c:(.text+0x1e6): undefined reference to `_end'

The other architectures all end their linker script with _end, so add it
to both the 64-bit and the 32-bit EFI script for consistency.

Fixes: d44fdb7d9b85 ("x86: drop legacy (PC BIOS) boot in favor of EFI")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
 arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf_ia32_efi.lds.S
index 0a3b6ef947..6f7dc3f551 100644
--- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
+++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
@@ -88,4 +88,5 @@ SECTIONS
 	}
 
 	.comment 0 : { *(.comment) }
+	_end = .;
 }
diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
index ed2ddd5248..fde296e571 100644
--- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
+++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
@@ -82,4 +82,5 @@ SECTIONS
 	}
 
 	.comment 0 : { *(.comment) }
+	_end = .;
 }
-- 
2.54.0



