Delivery-date: Mon, 14 Dec 2026 15:17:10 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd6rW-001uex-29
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:17:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2819020216D
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:17:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="QYWHmhO/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j5SIrvRH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797257830;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Aje1mldoQ5wLTPRxBz32TTOy33Db9+b1r2nbsybEChI=;
	b=YYupS9d7+2Xbaxu+Wj7BUjB4QQH4sRmtrNoUqATQvvVMDNe7r/XZmq191SzuUb9Gr2yYWI
	W6EIuqlVRdhZy0iyTWwPvqqa4IHID7H+f/YNkLACTU9cBuK8LNPnBAD0IjefJ5d7IEo3hz
	bsXb3hONqCv9DkPNUKlqFZKUIOS1b46a0QedqPJQnJ6iyOeMljvYEyUuO+GlCHcoYXlOMm
	7kjWeyih7rrMnCednOh7AfPHk/Hzyv+jqyjqQ9vQ/d2T/ZjU0I970ae/6pZv//I4oyZRO+
	FpsZViVaDA8SUbd73ny3odxEreVv8Ia5gFFg8C0kehzuG2ziKtdWLdyShv1k8A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="QYWHmhO/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j5SIrvRH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797257830; a=rsa-sha256;
	cv=none;
	b=Xc9+LQq/bcNkMrVIhQyXWYQQyuGLBd3t9FPHm4u4O+iMxUpvgRBgdzLSPjGO2NA+xwMzvN
	wSW1Jxrb0V7pbCgO1FnO6L58Jfb35vWobi4xe/VxeeGebTYRvg/d69zB5RZILDKzmL9/fq
	2/TH4zeyeUBNNWVK76VwNLcQEBk4Nn2bhGLnh01mOmulUC9vOM7fth3Edb8a9Qlhk7eWDZ
	QKrEvpICf8SYzNOWD3+vii9T/cn7A3S0kAFg8i8OCON0eEjGTD6Nwu68UmdzL+PRNOrmp/
	oYN/+MSkis81PHqOLMLM3vsbrIOsiKc3VMkHqNR6viZjvJi4DKQa5x4vGItvYQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Aje1mldoQ5wLTPRxBz32TTOy33Db9+b1r2nbsybEChI=; b=QYWHmhO/skGVsI
	oeZ22sIt77vncW08CyrkCHX/VTCtsdWC1sMgyT/3T5h6jo0W03pmi57D0ZJ3CiqnqktGgAgUUHY/d
	lFLdX6VZhDb5Cg0Yc/0QXvf2RtJQ7DmmITWRym/lIJ7HNsHsaso94o4OgfzNItSVLEtTtzAaCDDBY
	4dcdzdpWzxPbjpfEOqyYjB+LhGtA+bEeLFlvg9db0O2ezTtR2r1Jv8zrncLFkf7r5xZQORnthq5wz
	HpARYSgU5f7reOFElSQY3qmAap8DU1MSU8nGXTRNnJjtOBxDJ3OaLgVvKpMDauspWyOSYcW6o1qEY
	hK9Rw5z4WAjQec6PX2yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qd-00000007nVx-37CV;
	Mon, 14 Dec 2026 14:16:15 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qa-00000007nQ7-1GhZ
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:13 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35161605e9.1
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257770; x=1797862570; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aje1mldoQ5wLTPRxBz32TTOy33Db9+b1r2nbsybEChI=;
        b=j5SIrvRHMY1uuLGQR6fNsxlKD22C98C2UAUQfys48pzbI9VlVQ40LVRStIeTWxQ/Rz
         zDVuFcI61Ipd7U1ZIIgl8vJTowMC1hAJ92V4607Wu7hNVvoLgYCF+n68fAA2uK09RcVI
         hz1VjgfXdprHl/vPNxBpLjUNZOXGSP5YEqIPgl0USTHCLLqVCl4SrM5lvyXLEY5XtlnE
         EpwgD47PTw5+B+TUhYKl+c1/LilwtDBv2y1nSIyZQ9p+FIHwWqk5Jvi1IRWC+9DzuuN1
         58rv6K4OsEz5jtdgB6Bmp/eREIOwfde+kuSDvHsbUytwKRkRUcdEZSnj6ziAFlGuUvVN
         KR6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257770; x=1797862570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aje1mldoQ5wLTPRxBz32TTOy33Db9+b1r2nbsybEChI=;
        b=Me6Lm3iu6ZsDBgd2jFJFwVvz+wJSWUEdB0cNnW1b4Px4KORrv1tQY7eWTGdBkIq5JY
         5r3PycBQ752EAK9zQEQ59bcdM2iDIi6LBk56YPbxpQrlPEbiqrKOuyvpNCWZCYdve1Mf
         bfDAF6vGGmVz0ER+eN2HH+8eM1GpIgCUI0s47aIAjgq0bKYaCgSeM7fwMBcU+v8mxe8P
         le50gMGctyswe2RQy49AFSp8quF0G5QAoWjp7Z+MRUqRUgBrSdh0nuuHhp0KCPYNBXXx
         N0JTgTssKbGuXCEct0JRO1xNiqKuP5WIkyS5oihLuP7s/QFWIwafvdLj6i9QLNmZn7WS
         mpEQ==
X-Gm-Message-State: APuU4Z+c2oa9TeCGNOggtVs5piAflKRABVkbi0weYfAe6D/Pn2+RMwCH
	/3JQ5WpsV//+KYmSGwosfrrYN1vtOf43In2F3qpjZEomUQtdBm+XjOx0kzwioEuUvpU=
X-Gm-Gg: AZFdTZcNLrSf9Obxf1hjzlhQ/uRfMQdfAFYtyvH1cnmioK671Lnl7lUnV6QgUbq8Xx9
	BpdzJa9KeTIrfSbJFunZAcmzQ7Dn2oiBhumIdDb408D+eART/ZrAiV2L3gZkrw8E7X70m4bPp32
	2xjAV6O8x24hgi6vsWzjNVnTSJ3BUsmQFV3/TbGvcn1b35fDmCz7YW4WuRtkLHbfS2zLhgmh4/B
	VxyhNwLsT6cIhhysv+xPWTQh7kX673BV62q2XbvhdBHdXMixO6KD968mU97QFlHnzB2fuBnCepD
	pT3g+8V2k9XiIJaQOfkQG/RIhqKKFzFjP/ekyoPKWnzvLZNcgKCqoiGaWrO3vKL+xpXL9NFwu1d
	2b2sVH7nZaqETbTMUgbzgvRCv2NH+JCI11WT2f8J6F5RoZXUCG+b1srh6h4JHD+P9dCapYz5UVn
	f/pE7KhBp/L6BVLVxLI6qO+tWb+HfOwr6O8CsQHhqg6yy/in0ovPyb2/O+fPFVVj0LAXs5d3n1c
	GG82KV8V3y61hODHybz+NmDNTEy0eFZvwBIPLgWnQbdF0jSYUaBraZo/EPk3I6e1tKveqlHwxu5
	uoUpYkhEhCgl7S0ke2qbXx3r0QJlIl8nFSOlwpuXta0jSIPYerZx5kyIJtSz8W5ZBIhksrQ=
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr121037355e9.28.1797257770320;
        Mon, 14 Dec 2026 06:16:10 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:09 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 6/8] base: fix help text indentation in Kconfig
Date: Mon, 14 Dec 2026 17:15:56 +0300
Message-ID: <20261214141558.395767-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061612_364980_4C4A3F37 
X-CRM114-Status: GOOD (  13.21  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The help text of DEEP_PROBE_DEFAULT is indented with ten spaces
    instead of a tab followed by two spaces, which is the convention used by
   the other Kconfig files in the tree. Convert the indentation to match. 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
                             [2a00:1450:4864:20:0:0:0:336 listed in]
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
X-Rspamd-Queue-Id: 2819020216D
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::336:received];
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
X-Stat-Signature: c41oa8hd7osz78hnegc74p7xnqcui33p

The help text of DEEP_PROBE_DEFAULT is indented with ten spaces
instead of a tab followed by two spaces, which is the convention
used by the other Kconfig files in the tree.

Convert the indentation to match.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/base/Kconfig | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/base/Kconfig b/drivers/base/Kconfig
index 5766e2afda..d13ed303ab 100644
--- a/drivers/base/Kconfig
+++ b/drivers/base/Kconfig
@@ -3,24 +3,24 @@
 config DEEP_PROBE_DEFAULT
 	bool "Probe devices recursively on-demand"
 	help
-          The barebox 'deep probe' or 'probe on demand' mechanism gets
-          rid of the EPROBE_DEFER error code from probes by reordering
-          the device population and the driver registration.
-          All drivers are registered first and afterwards devices are
-          populated. When a device probing requires a resource that's
-          not yet available, the device providing that resource is probed
-          recursively, hence the probe callstack gets deeper until all
-          resources are available.
+	  The barebox 'deep probe' or 'probe on demand' mechanism gets
+	  rid of the EPROBE_DEFER error code from probes by reordering
+	  the device population and the driver registration.
+	  All drivers are registered first and afterwards devices are
+	  populated. When a device probing requires a resource that's
+	  not yet available, the device providing that resource is probed
+	  recursively, hence the probe callstack gets deeper until all
+	  resources are available.
 
-          This changes the order in which drivers are initialized, which
-          can unearth bugs in drivers. Board code that makes use of
-          different initcall levels to interleave with driver probes
-          will behave differently.
+	  This changes the order in which drivers are initialized, which
+	  can unearth bugs in drivers. Board code that makes use of
+	  different initcall levels to interleave with driver probes
+	  will behave differently.
 
-          If unsure and you want to fix implicit assumptions that may
-          break your startup, say 'y'.
-          If unsure and you want deep probe to only be enabled
-          explicitly per top-level machine compatible, say 'n'.
+	  If unsure and you want to fix implicit assumptions that may
+	  break your startup, say 'y'.
+	  If unsure and you want deep probe to only be enabled
+	  explicitly per top-level machine compatible, say 'n'.
 
 config PM_GENERIC_DOMAINS
 	bool
-- 
2.56.1



