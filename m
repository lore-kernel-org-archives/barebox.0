Delivery-date: Wed, 09 Dec 2026 17:12:18 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbKHB-000DTl-37
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 17:12:17 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 545E32021D7
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 17:12:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2VK6SS1+;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pL377NNg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796832733;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=BXTMz/H1UZkVw8FgfSiebnpu2WzRyhQ8vnVQp1k0+kE=;
	b=LCh8pFloE5w0RctBd9uWDswSyean8YjvgwkG5RVmwpKJ/CHQ3UxKzBIU8RnE4Gpq4t8xo7
	F7uiARZKpidjvRe7i2JQh1wmORX6e9iszY3oURM/OuHNdWz187SjqiEHp64H+OtZjZhLjy
	LsgtJtUgLt6Yy8LiiikjdFF3h9Zgb8eXyhSHbdPdczKrBo6629dMrA4kgXYJ2RPVou1e/W
	KhKkDlaF1tUDI+ArXDxsEXZNJU8wXX7rodR6KYjfP8WgnnrHVHW3uBeZeZvMJxeGEznhQf
	xIUiTu+Gh7ZYCs/MIOP8s0OYWvp9M0CW8m25rGMOgUnu78mKX9ed9Yia43iJ2A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2VK6SS1+;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pL377NNg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796832733; a=rsa-sha256;
	cv=none;
	b=B9xFEPc58TPFkJunpk/ANKKxBmiUrNvyn59OAYOgaT58O0tNWuQrwd4+bnI7aOodw3ia1i
	MVXqzY3g743/9V64wAbYYnZIKs9HIzleoyMCAW17YPBbKw0mk+x9fWSobHBmKKOLPOd0Ci
	NgVBygQftCkL5eVkm1ggVwp4F8V0+9pQiieE8eo4XNGgV75gALoY3Ee83NPdFRjt+gk0Ql
	HLK2Krj9YyHIYdF8mwxWnLiTINIKoNSp+7oR43fEZ7NjGqz/W9pYDzZHZzwwVVJaNihzW1
	Ay124wolQ4QBjJB+SvLI1rEqwpZQCE3p6s1lcoCe5p/BruPN3z0NkVHixiEPfw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BXTMz/H1UZkVw8FgfSiebnpu2WzRyhQ8vnVQp1k0+kE=; b=2VK6SS1+ObjSxalBXkAn+byguH
	cA1Tv89EMRjLtahEBvYJ1EO6dvrLLu8fGgRl+BCBjOk03q6YbU6R3w24WuvU8CUSPt542qwJXxA4Z
	lESgNw2iBjsDbi6On0Al+EKdayYN7+UerhWOqJWc41Sv0pxkJfidKsVbJ+mOHpamWPZ8ptfuuaq6H
	F13ZPTA3qKHxIIVI/I2HwX9LbtBYfD82ZI8EsGpHKnUZAcHSdkH7gXMTIHX4a0DLufQvENs/tQvUx
	ppTMAmlzfTdoCmCK54VJJW/Y/ZzHRgqDTtJjpSLvnAfDX2d7fyVjKOT03lV/3RA+r8NVp+ghbneE1
	8juCgRGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKFm-0000000CaVI-3sPe;
	Wed, 09 Dec 2026 16:10:50 +0000
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKFj-0000000CaUB-3LYx
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 16:10:49 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3b0082525edso9138951fa.1
        for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 08:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832646; x=1797437446; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXTMz/H1UZkVw8FgfSiebnpu2WzRyhQ8vnVQp1k0+kE=;
        b=pL377NNgNVdI4rd6Z8Clv08ILZdCHovljW1KGCOCsbxEmOEvhc3IHmnO5txAU4y7td
         XlcSmyFeghyqWZ9BpjSSaRULYCnWbTZTDPz0Kdu4qBgIul7JYspMxlTO63i8q31J20fP
         FD/ZQyZAYjV5hvZlxhLtVlTZGWpMFBgujtzsAlrADE1DViWTwawHVbxDTYXbB4h3+VS+
         5kMRpZhs9h++dC5CRp/ScW2c7zTXkWNcjc3wcKJTRdJMN/jcx62Olg259JGIqhYkgfxB
         ZC97IyyB6Di2+sKdeO5QuvuCLeqMHXSK7y05Tj83qO3t2dbTatPuskvNswyO3AC6G6aO
         2x0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832646; x=1797437446;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXTMz/H1UZkVw8FgfSiebnpu2WzRyhQ8vnVQp1k0+kE=;
        b=096PZMymYMMfCEu35UJ03HqFq08tQ8uktIeWxOMdaqF/MGTdVbUpJ4N+6dgjwnmJWc
         3nX8L8SdXQ0o7SfLJBo9XYwc0ZzuOP8yfPBvs1JYOsLA1a04Dy0WHS+KBdtrjrzcrX1g
         sm0l4DGSIgiAkUlW0w2/+CGOXihB7Hvu7HzXKeLfaULYgP8tPPQYTzgevKWfrD4iCs3K
         G5g96QzCMWrygooVlOBLpqk89sl1NP1PDLSrNpUShpLszY3w53ES4KM0t6GAiWhXMxdB
         +ordKTyNDrAEucr59eh7zraSAYKu/cTtkjCBo2dzvoyhAPNM5W4u7vpVDYSxXC9YDCbK
         Mb7Q==
X-Gm-Message-State: AB4q+uG77mRghA/yyCTNo2tsnV1Y06F//HYqc4PxIyrBzer42irJF8QN
	iCaECvge3/FnVAm1hlhMEZDOA7B/X5XTLhAglrUg9Mo6H9cYKDNyg9H1b7IQzGJo
X-Gm-Gg: AZFdTZcRfaAvpCyVt+AtURz/Hc2RnUyH5UwfEO7ED5nd/Li4WwDBQKbC8mIrZF7r5I2
	o/KURM8E6AAiYJuoT3q7semWXZmoV9Frzw9K30ug0T0KzwewzgOv5pY4xDUDxSuRb23q1tlStnI
	OWAEBV+Ps4DXFYo/NBlsBEwocDTUOgCuuHrzXUmOLZugC3zvU695aXCfEzTeNghKvhj8tKKVXbf
	Ao0npH1xb7xWQr16kEhCMmCb0mg8ygGwwZcYPr9LeqyrpSQ3CoWsnae0dzEbveuSABvFKvrqtmW
	gG6gD5V7N3jYASmwkBkY3jbvSuY0SMbnkA89EUFMhj7Ho4MnLaHKajFu6U98gbeebatt2fAoA5C
	xzJrecnFhyR5Et8KhD/lXOc8OwDB392Eg38dgF82i8o2xrgEyMLKzFSXFF+2YmOnqxyK5OmGkw+
	rBxMtvg8D6V10KLVHaq2CHMlzhL0av20wF53ItLH5TmRALctBy+ZQgyQ87p+K+8SXvZ1azjeND5
	Ot+vj+iK1lBjIl+8ULvblRmF4IvZLIPaTtNsx44iarQVwVNuls1OB5Iv8CHrwRs/JKmyAhHUYv9
	HdPAX/2vkaaj6JERStvCVD71uC9CI7owPaDWJfd4uoNj+PJQEeiy75Q=
X-Received: by 2002:a05:651c:c8d:b0:3b0:205e:f422 with SMTP id 38308e7fff4ca-3b0447e14b0mr7619181fa.14.1796832645439;
        Wed, 09 Dec 2026 08:10:45 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045636a42sm5315791fa.0.2026.12.09.08.10.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:10:44 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2] env: emit the default environment into .rodata
Date: Wed,  9 Dec 2026 19:10:34 +0300
Message-ID: <20261209161034.3266392-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081047_847092_50F5766A 
X-CRM114-Status: GOOD (  10.39  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The default environment blobs are emitted by scripts/Makefile.env
    into sections named .bbenv.rodata.<name>. Only arch/openrisc lists that pattern
    explicitly in its linker script, every other architect [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
                             [2a00:1450:4864:20:0:0:0:22e listed in]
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
X-Rspamd-Queue-Id: 545E32021D7
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22e:received];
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
X-Stat-Signature: x6gddqze5ptzbo3tk7wgyfwb3i1m77gx

The default environment blobs are emitted by scripts/Makefile.env into
sections named .bbenv.rodata.<name>.  Only arch/openrisc lists that
pattern explicitly in its linker script, every other architecture relies
on the bare .rodata* wildcard, which does not match it, so the blobs are
placed as orphan sections and their position is up to the linker.

On x86 EFI this is fatal: the orphan sections end up after _end, so the
default environment sits in memory the allocator hands out, and on a
64-bit EFI build it was placed at 0xc2540 while __bss_stop was at 0x9e700.

Name the sections .rodata.bbenv.<name> instead, so the common parent
comes first and the regular .rodata wildcard picks them up on every
architecture.  The openrisc linker script no longer needs its special
case.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
v2: Rename the sections to .rodata.bbenv.<name> and drop the openrisc
    special case, as suggested by Ahmad Fatoum, instead of listing the
    pattern in the x86 linker scripts as v1 did.

    The public key sections keep their .public_keys.rodata.* name: the
    wildcard *(.rodata*) in front of BAREBOX_PUBLIC_KEYS would match a
    renamed .rodata.public_keys.* first, leaving __public_keys_start equal
    to __public_keys_end and no compiled-in key registered at all.
---
 arch/openrisc/cpu/barebox.lds.S | 1 -
 scripts/Makefile.env            | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/openrisc/cpu/barebox.lds.S b/arch/openrisc/cpu/barebox.lds.S
index 3473181b02..726a9ca080 100644
--- a/arch/openrisc/cpu/barebox.lds.S
+++ b/arch/openrisc/cpu/barebox.lds.S
@@ -50,7 +50,6 @@ SECTIONS
 	.rodata : {
 		*(.rodata);
 		*(.rodata.*)
-		*(.bbenv.rodata.*)
 		RO_DATA_SECTION
 	} > ram
 
diff --git a/scripts/Makefile.env b/scripts/Makefile.env
index eb17900e44..e615b67a73 100644
--- a/scripts/Makefile.env
+++ b/scripts/Makefile.env
@@ -16,7 +16,7 @@ cmd_env_S =							\
 (								\
 	echo '\#include <asm/barebox.lds.h>';			\
 	echo '.section .note.GNU-stack,"",%progbits';		\
-	echo '.section .bbenv.rodata.$(subst -,_,$(*F)),"a"';	\
+	echo '.section .rodata.bbenv.$(subst -,_,$(*F)),"a"';	\
 	echo '.balign STRUCT_ALIGNMENT';			\
 	echo '.global __bbenv_$(subst -,_,$(*F))_start';	\
 	echo '__bbenv_$(subst -,_,$(*F))_start:';		\
-- 
2.56.1



