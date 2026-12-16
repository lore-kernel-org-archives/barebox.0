Delivery-date: Wed, 16 Dec 2026 10:14:41 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdl5t-002Vhu-2p
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:14:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5AC89205A6A
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:14:41 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zdkn30rK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MyJnZiEK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412481;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=0TeTRxWu7ujDEWnPirH+Pr+tVfbYqMZc+pBCaUNOq5U=;
	b=dQ843u+E7rKYhhrihxUI9VmPVnNnCe8yatE9CADrZG6rFM3s2mpwiJbPoMGNwrvsgw6EdW
	xGI0U+4pqRTNMWpf03PgbAtxcslQmeDms1qEP6787UyFOq1TpD2HCN8iJkQdX8kxvlkshk
	7iAkSGlcs1qVRpjTyNJfGmBohaZycN6f5dhLJQMYtD33q6KOYBuhD29d59FZWLApe1LMPT
	cReZeaAsUxDvklxz8+WSYL1nDLM3d9iIMA+xxINtR4hap9MEgPPPO9thI0q4AC7jqQvgpP
	Fi1WGHRSYxIlZ1MD5zQ5I3OHOsrWNQ5viahy0Tl4OGy/lSpyUxm46m9ntbWEEA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zdkn30rK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MyJnZiEK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412481; a=rsa-sha256;
	cv=none;
	b=GOGUQNFKVwJNWv2+FYi2mZwJKH81sChKDkyGVY7q2HRITL1zgEL2/+MNpMb9yYPJM/aWgq
	0EDQ9ETs1lbDPj+MpldUS0x4PbH0xqydcGAD++heG/jnng/nVrI7SZiIlx9/7EmqyxLRIy
	okZK7douEZL/BvFNEMSfEYrT/b+0MC0IC2Gi+omsiURsXqbs4mQEtseQBNOXPXYWsBxMw5
	jfyLS4pvjfio6Z+Lh1ga5GK4U6XpcymwkZykDNCLqQmycaJ+Dqkwr8iOum7YGeO8B0Qfgc
	6YwAkmc+WaOxhp+lndQBafeje5N7RJ4VafGnrAgEwSEQ92zmC2JXxbiEx3Zmcg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0TeTRxWu7ujDEWnPirH+Pr+tVfbYqMZc+pBCaUNOq5U=; b=zdkn30rK4o1FvS
	K/y0Pq8Ps74I+ojbgzk0z7sIZhu9GkJsnMI0/zByvZmRlqg7vLUYplOoWk28qirfMir/i1dotXrwE
	jmLxm1/9DotBNP9CpYt57kS6/wu0QJR0KCPE3liQKTGDLs0QeHFEgN96IgZL77M6/AqUO0uwVtChW
	fId26wb/0VqkFcD+uTLSAhA1KuAzbwbHN1J5X3uXkHECs7eCONaZ8T+R0eA7vNPAIYvdp/aSWmRZ0
	KjvQQm/Jk6Au7c3oP8gpbpZZ+9U34IQSGqcSQTVAPc0qJkyC8uM0vROxaMrf8rMJETV5tZ7MdYbC+
	BxjDQZJXRP1MmWjo8/bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4t-0000000D5r6-3zh5;
	Wed, 16 Dec 2026 09:13:39 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4q-0000000D5p7-3f13
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:13:37 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3b035644debso17367321fa.3
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412415; x=1798017215; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0TeTRxWu7ujDEWnPirH+Pr+tVfbYqMZc+pBCaUNOq5U=;
        b=MyJnZiEK7C3+yMpht9EljuQJA7wGukkUQbpdNt7R1n4QEemJbPU0GEWecXR9fwB9Fp
         mqs/VcPB8Fp2CPZNH+78v+B6+s8OdYItgKQmi38qAGxjf/1JBSayD9tmIe4tqpTbc6lI
         YRYf+afLtnEYjEstByQygFvJN0WUQQIGPnuB/920PTroGazjdnAHDio3wjYjfs9IEaqs
         Gn4PAShHziChAR7IQCLU9ToGsLT3x96LiAYzW5EL3e5IOab8RexLhwnRZinvk23yd8W/
         B0SCrLTElUwqVTIOhosbgQcnTPyus+ZoPRHvJVoM13k7tuxiOfdPUfllFo6LqPsw8w19
         8MeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412415; x=1798017215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0TeTRxWu7ujDEWnPirH+Pr+tVfbYqMZc+pBCaUNOq5U=;
        b=Pn4Z0G5vkOd1ESCV/E7ao3gSbW8uNw5HffLU1/Cx2sQQNmJnfYKpjmBUibHknVVw5x
         EpEOPKX8XlsE5YQQ3izqvqgosx6i+m7K/qUPwa2rifbioqkKrZV72oksLc86T6xKPaXc
         uBcRKe9ldSs5cpp6+4JXEkU9S+ewd1Q6K9K82SMtwDATjees80yXuXPoNeiIeOgqUimY
         9Xyawzi2kv1ahlUB2FN5x0+qkfMBCO18nIc4P6YS9OcrwfP2hLxSJYjU5vbfi8Dpe1rp
         j23aRTEZnoZ1a4wHfMMynCl1qpaFpZBqCuEsIErJRitT/tr5nOOGjLwtJpleXqOMx5dD
         O+KQ==
X-Gm-Message-State: AB4q+uGor4IGLiy4cKU8M84rdlCPGzPDIm83kO02stBJV9bO/fFigAh0
	+M3utAwHmH6khB5iP1e8yGpztL7YzRjlz1yYnbmgrDy31CcUNiRDwy7PUtqxf1fE
X-Gm-Gg: AZFdTZfrL7n+oBp8l57oR/tRAR5djxMtrb/LzwvMqMsxcKRKYq01cA0qrH63vHOUaPn
	3z+aCHiKP1U8cU7oqxCNsVeN9FYpjbxqGMRsPJvmkP9aKr+0xiJKQfCpH4st7gQMOVF+5ZP+dj3
	MllvjOaeeb+6lflHuNYCn+Pk4yvRwrL123izmgAVHTMNmLpbx7A86Kz5H5anqcUdE+gN5jDiZ6H
	LdixhXMkVnrU01Ho3scnZiWdXc4bSJ7/hboqaFQuw2TgdL2pdjzjnV0g+U2lXkL+Mj84NlIpvhM
	nCtxbZpkKQPLfQXXfiK4akl3A0sJkTwAM/giIloHWaaT3iD+2zLbN61Km3bzNOoxkLNdSBhBdiV
	wpiPwmU0eA9OGF2aLREYUZ3tzCGUxJ6xVLONatqD5g1TVH4hlxb8Lr+aPtOeG/v8ZlWfINIpTtA
	b1ljiSs0vklN9EtrUTpLk4A8ubA4TndRFwYxoawSCHY8jhRaBsy/l8qENsLehLlDjRQx8PeAEKe
	oGdsde+am3ShDQBxsdHuBg4/qpzvp2c2jGjlsfhAGIh7kuvfOZZkVv/y87PuVD7a4d1qYW76qxA
	X31zk4BREBCpHkVImd5RjteGdjM4xFcx2YwOVufbe9oPoG2/TgPHLFbrjlGOXE0gJPwmdCtJuhF
	lb0nL6oYPmhjMGyTi
X-Received: by 2002:a05:651c:a20e:10b0:3ac:dd62:754d with SMTP id 38308e7fff4ca-3b9c930e053mr4488271fa.17.1797412414680;
        Wed, 16 Dec 2026 01:13:34 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de993972sm5097521fa.26.2026.12.16.01.13.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:13:34 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/4] tee: optee: sort Kconfig and Makefile entries
Date: Wed, 16 Dec 2026 12:13:16 +0300
Message-ID: <20261216091318.3844392-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011336_927888_A2F55D79 
X-CRM114-Status: GOOD (  11.59  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES
   although the symbols are otherwise alphabetical. Move it to the right place
    and sort the Makefile entries as well. No functional change. Signed-off-by:
    Alexander Shiyan --- drivers/tee/optee/Kconfig | 18 +++++++++--------- drivers/tee/optee/Makefile
    | 2 +- 2 files changed, 10 insertions(+), 10 deletions(-) 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:230 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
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
X-Rspamd-Queue-Id: 5AC89205A6A
X-Rspamd-Server: mx1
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
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::230:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: bz94gyqqtukszu6154bx9bcech4acicw

OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES although the
symbols are otherwise alphabetical. Move it to the right place and sort
the Makefile entries as well.

No functional change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/tee/optee/Kconfig  | 18 +++++++++---------
 drivers/tee/optee/Makefile |  2 +-
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/tee/optee/Kconfig b/drivers/tee/optee/Kconfig
index 92174a1a41..0b1078e735 100644
--- a/drivers/tee/optee/Kconfig
+++ b/drivers/tee/optee/Kconfig
@@ -23,15 +23,6 @@ config OPTEE
 
 	  If unsure, say n here.
 
-config OPTEE_DEVFS
-	bool "Provide /dev/tee0 interface"
-	depends on OPTEE && FS_DEVFS && EXPERIMENTAL
-	help
-	  Userspace accesses OP-TEE via ioctls and mmaps of the /dev/tee0
-	  device. This are no current in-tree users of this interface,
-	  but it's useful for compiling libteeclient + optee_tests for
-	  use inside barebox to verify proper operation of CONFIG_OPTEE.
-
 config OPTEE_AVB_PERSISTENT_VALUES
 	bool "Android Verified Boot (AVB) persistent values support"
 	depends on OPTEE
@@ -41,6 +32,15 @@ config OPTEE_AVB_PERSISTENT_VALUES
 	  pairs. AVB itself is not implemented in barebox, but enabling this option
 	  allows barebox to use the AVB persistent value store.
 
+config OPTEE_DEVFS
+	bool "Provide /dev/tee0 interface"
+	depends on OPTEE && FS_DEVFS && EXPERIMENTAL
+	help
+	  Userspace accesses OP-TEE via ioctls and mmaps of the /dev/tee0
+	  device. This are no current in-tree users of this interface,
+	  but it's useful for compiling libteeclient + optee_tests for
+	  use inside barebox to verify proper operation of CONFIG_OPTEE.
+
 config OPTEE_RKSECURE
 	bool "Rockchip Secure Boot PTA support"
 	depends on OPTEE
diff --git a/drivers/tee/optee/Makefile b/drivers/tee/optee/Makefile
index e89edc876d..a5ae55e67d 100644
--- a/drivers/tee/optee/Makefile
+++ b/drivers/tee/optee/Makefile
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
-obj-$(CONFIG_OF_FIXUP_OPTEE) += of_fixup.o
 obj-$(CONFIG_OPTEE) += optee.o
 optee-objs += core.o
 optee-objs += call.o
@@ -7,5 +6,6 @@ optee-objs += rpc.o
 optee-objs += device.o
 optee-objs += smc_abi.o
 obj-$(CONFIG_MCI_MMC_RPMB) += rpmb.o
+obj-$(CONFIG_OF_FIXUP_OPTEE) += of_fixup.o
 obj-$(CONFIG_OPTEE_AVB_PERSISTENT_VALUES) += avb.o
 obj-$(CONFIG_OPTEE_RKSECURE) += rksecure.o
-- 
2.56.1



