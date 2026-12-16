Delivery-date: Wed, 16 Dec 2026 13:54:44 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdoWp-002Z01-1n
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 13:54:44 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id EDBED200210
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 13:54:38 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kX+1THTp;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=otbwv+u2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797425679;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=FJS1dveBm0P04m5DlnBCxUKGSlrddpqwKxdKPUWD4T8=;
	b=Rf8AjSeDl/TALMSAn4Hm9rLEepfBra77UTeMa/LRuvT6AIjVobQi8suQoljvhRQO3Sbe1J
	sV+T4hxv7JFj1FNDUQ+XBqd/oevLCRHNt0hrmpl61UeTK7YTrkiCnzgiDNkaFhA3SZ/DmN
	ubkJvO9mpNaOH2C0Z2CRyypsX5ygnLGyNnFTMlcXwlFwkVhSxRPDyOW+oEVTJ5vCT3yudT
	QgqJnvPGBCjKyJkAwQETGaBQBURf0JzP4Csq/PgWtzkfrjlShDvO87XGwZkvn4453WeYkX
	r4JrJS9yYP0DZSvEu6ILMTcJChHD9Y+KojDGE5yAXE+p2TrtJ0qwR6UUtc1QAg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kX+1THTp;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=otbwv+u2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797425679; a=rsa-sha256;
	cv=none;
	b=Payae65eT3tPS3TgKQ5QAcm/cZLQ2HqqX5yuSlN6luDEmgY3OrWOYognI425lfGGp4Dtwr
	wtqRV2lnh1osmHVOmqnUcN/tgU4wpAKRgVOvhNiSi5eIzSVX8n41OeaUFM3c+zO7i6/T/B
	Hz9o6E8Or57Eq1LcK+tIwQobafgRoXbD6CBMVZ5io+pWB6hgdXxMsYJOi0vV8PRO73fR4E
	j12RLS4mtncr9ZVBK3+NInZG8zryoEv6zwv9PvfIS8NTMRfuACdv3HuNYcowiu2lHdh+MJ
	UyjwF3DhWJ0kDXuKRtVP/XkML9YXkZK/PDdNn4WrkzZrnk3dVSWEm28x2jbsag==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FJS1dveBm0P04m5DlnBCxUKGSlrddpqwKxdKPUWD4T8=; b=kX+1THTpqDCjts
	jNYwNz0SswFddJM5+dXVsxtW+HqU1UVv6xpNkSJ/JUkT6YchwoRd4lW4LnETuSKqA1CpFHROV/v4y
	8zGf0SeO1+lmRC4GDsloSvXI9MFoG1d03kvGbDoNL1whKyOt7qTHo0H9bePet7HeiioinQUsQ+3Xr
	uqdRSWM5V40SHZNMjCdf9LIzm73K0bZ/2534kIU6nlNKMUlV96Vynmy8Kl3epwRqf+4DuUOwTMJET
	Sg+wh4XVGk3q7/FdYEDc1XzracqA++2Mx67Sc5yAKZXmaaf9S8rQSX9KaCLUvHbiX8lfpsVYZRrSs
	KxaPzgRmwGplfGkLyGUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmga-0000000DToN-195p;
	Wed, 16 Dec 2026 10:56:40 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgW-0000000DTlG-2mUZ
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 10:56:38 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3b03abeb440so13341691fa.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 02:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418594; x=1798023394; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJS1dveBm0P04m5DlnBCxUKGSlrddpqwKxdKPUWD4T8=;
        b=otbwv+u2DlXc+P/sNpEdpNsC+MuIHViceSRKrCIITgxsSIeZrJPT1WW6xUmH+5VZT5
         bZIeHJhKHl7YugbUzA9JYEWMARWgOLFeIzEDNB5IW2u1QCWgEcl9UPLZwFEMaIXYpcYm
         NQVwtDK9N12mv9JIUJPrWJr/Yqskbjemhhh9YWX8Tigy/vlzCHO549Y54gPPQ+E/soPr
         pXzxznDCP+cN9n7dycpqeRQ22jIeWV4WBoARADkFTgzkU9wQ76/J4BwxiuGrfeTgYqGA
         GNHm32RhTZSiQPiXxDZpaFO7yO3dKvkZVCsutiStzAmEvL48VyDUzAfLYT3ewx/L8Xtk
         KVng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418594; x=1798023394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FJS1dveBm0P04m5DlnBCxUKGSlrddpqwKxdKPUWD4T8=;
        b=VKAm4l0mXyYm9KlSU/jypNcl7T9XypzIt1kDwnTVeUw8XtzO8Djorn0XVBBolmKTd/
         A8EFInf9gD6yNQJ8pT+WVpMi7sgCHcp5OQ2vyRDmHPfEcoIfQPZfy0bcM/ozr8fRMn8+
         vk7TOeOsJMfChhCusW+v1iG/dXvmtMiSrWNE+BsFitL8+uzxwA1BPsoR5Fo8zgN3clLl
         Cda34GM0TvrnZoJSaC+3ft0BUHbtcu1yoLL39UigmhHTunepn6U16KutxqZV38lVk0cP
         b8OIqeXJYY0AYi4TVkxmxGYFeUnzwzunNobaQMtLwGj/j4FwJaeuGH2hvh4JB968wUnX
         24gw==
X-Gm-Message-State: AB4q+uFmQ5xoDPOgEJJEVWewhahvDgFt5nBAioZtBkxbpug9WpZbcIYo
	lobV5I3NalhccWPiO1wLiB0nMEDSrCvE34R5YOr5eJ5j3J9cS0w94nL/itWNnawe
X-Gm-Gg: AZFdTZdoZTpranegL+SHF3fmPtJc49avIbbyVrwlDo8muHdSJwld6UIFUqEHXEI3qtS
	d4jLTTVSoCk3woXlzsxqdrmEPcjvIoAi/v1WL61X4MgrEIopCWosBH+EwqiIy9Sp3z/wiV9Trrv
	04EaIyk6RjWuE6kps7PxAWvwwKD4oxiYyRq/D8fBxUwiInDcqLKEWpmSnaAFwCZkaD3/lyilN6Z
	oa6LJlzjufke2zF7AxtSeOxxaEl2bzcUteg5giKS5FHo4Zsy+0auVEG3ns/6ieICqPH7PdWNgfs
	H9Dwxaf1NXSbEpLrZCeo+9P+ocVWHp+wV3N7yW6HG1ITZZYIzUTMmqykG2kYVH7yzHEcnzZsh7q
	TpnaYS2jWnGq2pPPXV1PBL+dSHkLc8c9cgeeyUYQ8gHL57IQT15sJsKDX7RwolMJrHWVLXSS461
	ECLpj37zKRTyBsy9Y7YhOp54/NG2qUbxURI1eQAulvl2NdOAIkLwenZZ0kFchVlDUXlVB1knLJ1
	kAhIJNp9oua0e9Co2wYlru5YZPUDqGyaMRWpuBN5szijuPftLdnJ7j3dcFzfKh4oIF+mmYDS0Jq
	LdWqApaEGgzZncQzknRlyGox6j821codhSRBth9UI2m36JUFVrt2PGHOdgYGZ7HPiqi/mlEmGWd
	YAINsRSPlhfclz8I=
X-Received: by 2002:a05:6512:3b8e:b0:5c3:7faf:fb14 with SMTP id 2adb3069b0e04-5c54bfe9503mr678154e87.40.1797418594210;
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc67sm1149632e87.50.2026.12.16.02.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:56:33 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 2/3] kbuild: build the dts directory from one place
Date: Wed, 16 Dec 2026 13:56:23 +0300
Message-ID: <20261216105624.117518-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105624.117518-1-eagle.alexander923@gmail.com>
References: <20261216105624.117518-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_025636_720427_101F6555 
X-CRM114-Status: GOOD (  10.28  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Every architecture with a dts directory adds it from its own
    Kbuild file with the same line, except openrisc, which gated it on CONFIG_BUILTIN_DTB
    and so skipped the directory when a board had a devic [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22a listed in]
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
X-Rspamd-Queue-Id: EDBED200210
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22a:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 4s7fpebs4yrpadbx97wk3ti6gi44w3bd

Every architecture with a dts directory adds it from its own Kbuild file
with the same line, except openrisc, which gated it on CONFIG_BUILTIN_DTB
and so skipped the directory when a board had a device tree but no
builtin blob.

The top level already knows the directory: dtstree is derived from the
existence of arch/$(SRCARCH)/dts. Add it there, gated on CONFIG_OFTREE,
and drop the six per-architecture lines, so the condition is written once.
powerpc is unaffected because its dtstree stays empty.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 Kbuild               | 1 +
 arch/arm/Kbuild      | 1 -
 arch/mips/Kbuild     | 1 -
 arch/openrisc/Kbuild | 1 -
 arch/riscv/Kbuild    | 1 -
 arch/sandbox/Kbuild  | 1 -
 arch/x86/Kbuild      | 1 -
 7 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/Kbuild b/Kbuild
index be6b1c0dd8..4061413280 100644
--- a/Kbuild
+++ b/Kbuild
@@ -36,6 +36,7 @@ obj-y					+= fs/
 obj-y					+= firmware/
 
 obj-y					+= arch/$(SRCARCH)/
+obj-$(CONFIG_OFTREE)			+= $(dtstree)/
 obj-y					+= $(ARCH_CORE)
 obj-$(CONFIG_RUST)			+= rust/
 obj-$(CONFIG_EFI_BUILD)			+= efi/
diff --git a/arch/arm/Kbuild b/arch/arm/Kbuild
index 46ac4ec2c1..cc87f668df 100644
--- a/arch/arm/Kbuild
+++ b/arch/arm/Kbuild
@@ -7,4 +7,3 @@ obj-y += lib/
 obj-$(CONFIG_CPU_32) += lib32/
 obj-$(CONFIG_CPU_64) += lib64/
 
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/mips/Kbuild b/arch/mips/Kbuild
index bf768c0c9f..bf9f8124f6 100644
--- a/arch/mips/Kbuild
+++ b/arch/mips/Kbuild
@@ -3,4 +3,3 @@
 obj-y += lib/
 obj-y += boot/
 obj-y += boards/
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/openrisc/Kbuild b/arch/openrisc/Kbuild
index 6b871b293e..13dea6b7bb 100644
--- a/arch/openrisc/Kbuild
+++ b/arch/openrisc/Kbuild
@@ -2,4 +2,3 @@
 
 obj-y += lib/
 obj-y += cpu/
-obj-$(CONFIG_BUILTIN_DTB) += dts/
diff --git a/arch/riscv/Kbuild b/arch/riscv/Kbuild
index 3b28b57929..d06a9aa249 100644
--- a/arch/riscv/Kbuild
+++ b/arch/riscv/Kbuild
@@ -5,4 +5,3 @@ obj-y += cpu/
 obj-y += lib/
 obj-y += boot/
 
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/sandbox/Kbuild b/arch/sandbox/Kbuild
index 46dad92190..615f5faac8 100644
--- a/arch/sandbox/Kbuild
+++ b/arch/sandbox/Kbuild
@@ -3,4 +3,3 @@
 obj-y += board/
 obj-y += os/
 obj-y += lib/
-obj-$(CONFIG_OFTREE) += dts/
diff --git a/arch/x86/Kbuild b/arch/x86/Kbuild
index 28744c7dc5..46b95040e5 100644
--- a/arch/x86/Kbuild
+++ b/arch/x86/Kbuild
@@ -2,4 +2,3 @@
 
 obj-y += lib/
 
-obj-$(CONFIG_OFTREE) += dts/
-- 
2.56.1



