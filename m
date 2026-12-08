Delivery-date: Tue, 08 Dec 2026 09:15:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaqMh-007ajw-1n
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 09:15:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 14EC6201ACF
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 09:15:59 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MwzyXHny;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QUd1pay4;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717759;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=u12zX0IieUYmrCJoSgnOMJBkHs/XHNe7sV96O7fIjWQ=;
	b=eq4v8jztpsx7UUv+q0goIgfk+DMkqyDWrzfTnCtxLWt1Yt1SzSE5hSQ9ThFNVqJMOlKram
	e9SQU0enWWsTOd47XYQER4uM3jCw7z+MOAJMOn9b21NZWpthj4EegA7rkbsTWTji6bE0ES
	EB8/KQ/tKPP5MfyNri1c7phcw7rys12R8kIJno8TIY1LrwAkqMP3xBU8aA+kMn/WBPCPa6
	xejxSI9FWSm7xZ7OJOx7JcM3VryIVUMAGBKKdXgnw9dlV/U1yWLwVf3r0BTSkAOQzznW70
	vlC5OKUHUfqD3ctAr7DsHI0L2tViUPe848r1jmZwYmrftR4DvlnJCb0RpoO41Q==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MwzyXHny;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QUd1pay4;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796717759; a=rsa-sha256;
	cv=pass;
	b=J8BuqY5VdoWuiA9faokDzNEkyD7MtO8QYOv7fTk2zamdNa3snBXHDqD3ovj3ZOgHyYt+J6
	m5eEbEC6LMEIr1jVGGx5Q23Y2GDNaM/ngSLsgQmMjaQ9uEZrjarGJjsaYktzzjRplxoqjE
	0/oTG/gValgUpLE34dAgofdHUlc0xJXXe5FhJrKTSnK8z++JGqqrvF4Zg6UBCBAu0Z3ynb
	QXX5NNPV+1+LkgjaUBbe5sExEalpCL+7im/8WYG6FE47xptTB2FKvtXUdpOVtiL+cAdf/T
	a1flQaqlnPQEeyN1k74pzzs/iuI7foqi5T6tQoXSU/oROJLQLE0EoToEadQBng==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u12zX0IieUYmrCJoSgnOMJBkHs/XHNe7sV96O7fIjWQ=; b=MwzyXHnyAc5TQee9orRIqYcxJ/
	5LOBKKcnItbtKWNdrMH18yH9RXCUVDnnyW+LQec6ImXRHqGnWKIG3pJiwLQ9FIZPOKbnqdSN/NK+H
	7vPprID245H2EUj5eTDcAiGGqMvS3sOfUPwVYpVNegU5Py1fW8YU8Q8D83YMiK541F66aQ2C1h08S
	wkWJBaTPcHdS5btgGOp8x5GCKyCvkMLqGbGWd6pQwgDFkyk+2HakbzFFWkfIbFAyZo0fRgPfNXT/x
	z+c78zpnkAAylQ1gQh+cq19hfmzpf1KDMoEaywIdlx8StJkLG64730X1XYw01sLuJoOzWK4fmp0O+
	3AGKdXtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqLd-00000008SX1-1L2h;
	Tue, 08 Dec 2026 08:14:53 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqLa-00000008SVz-45Nl
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 08:14:52 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BAFF8205BEC
	for <barebox@lists.infradead.org>; Tue, 08 Dec 2026 09:14:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717687;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=u12zX0IieUYmrCJoSgnOMJBkHs/XHNe7sV96O7fIjWQ=;
	b=QUd1pay487iRXHLegKXaetBKngJzt5aL91yIFr5Pmgu/s86sY4Zjxs81lFGVeOLr4x2D26
	yx8ca5zNbf6W+m5WkyoRZgYVuemBZxv4ed9+waroQbo2bcvudgr6sbyM8/1S1iB26R8X9A
	inh8/m8UDTw6lJsy+9FYewsUkzcT8EkwVvhSaw20EGqtzXq8If4jfxVEdKDatz0/1iKEy4
	OGHU+oiWll3pBgi+hQqHIPinsIZMxkewMmXi5hPyzPUWdSKXFJh3bif7nlHqnavxHsRZ4y
	JvIMko5vC50b4frhkirj7K3y4C0PP+0YXeq5WjtjDbCbwChF5SyIGk77yiIb4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796717687;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=u12zX0IieUYmrCJoSgnOMJBkHs/XHNe7sV96O7fIjWQ=;
	b=DzJRQQtJcdJMaJxFq7T6RZlqKWac/ze+wLmzWyWuuwpekotrhrR+ltF/BiLtXEU2ixTVBW
	A+XIb2+30nDQHb/3w0dflc/n7e8WdXvQwDI7Qv7RsGyt/w7Vzuvukt6rfDSylMww3o949v
	gTUW1+VbUmFfCR012vEMhgZYUpuqsscqVddCn7kIVawjq10A/1PqBrzWiLBuakDf14udjA
	q7spIYp9HV+Eu1vUFCxoa/9WhI48TflyijuUPRXzZBHG56udTPqDBwvbAIsB1XwBJ/BN4y
	s+gglyjfBQdv6fYXNQ8qJ06XakgahouWL3imHrRiTVPwCFc9wGPqQ8bEwkVIyA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796717687; a=rsa-sha256;
	cv=none;
	b=dhvGvckffdR+N10jybIrmb9CHAuIrek0L0wox2tDYdFo/pIfrUtqrAoZ1JPwWgY+kMeZye
	eWcVKD+q+8LNTqW0B1QHFwHk56r6mjP6M0dGHUs1tbeYSwNJY8LNZ/naH89ie8cqh4FpiU
	/QJsNf4ivi4tKswasZjWx02MUBf78gil/i/xbKxeOmIJELmQ9sDFWy0ZMa0bBsEcoGIKmb
	R3E7kUzYwZp178FXLEPwBSExq1v17H/+C+XYhjk/UTTbzHLzhOOyrmJ5k7dcbC5XEz13SO
	4s3owKYiF+Iu4HOE8hyZWpcQl3BDSSLlunr+oydwlkcvgvjjQmzeZKajZcGtaw==
Received: from dude06.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::5c])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <m.felsch@pengutronix.de>)
	id 1xaqLX-003O0J-2D
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 09:14:47 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: barebox@lists.infradead.org
Subject: [PATCH 1/2] kbuild: dtc: allow adding device tree overlay fragments via config
Date: Tue,  8 Dec 2026 09:04:48 +0100
Message-ID: <20261208081444.2240770-1-m.felsch@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_001451_168182_A247D3DB 
X-CRM114-Status: GOOD (  13.31  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  CONFIG_EXTERNAL_DTS_FRAGMENTS allows an external build system
    to append dts fragments to the device trees compiled into barebox. Device
    tree overlays (.dtso) built into barebox, like the QEMU virt fla [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: mnchzhz9zxifgx4tk4d944qua3gy7qa3
X-Rspamd-Queue-Id: 14EC6201ACF
X-Spamd-Result: default: False [-63.21 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	MID_CONTAINS_FROM(1.00)[];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:c01:1d::a2:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	DMARC_NA(0.00)[pengutronix.de];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a0a:edc0:0:1101:1d::5c:received];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[m.felsch@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TO_DN_NONE(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	NEURAL_HAM(-0.00)[-1.000]

CONFIG_EXTERNAL_DTS_FRAGMENTS allows an external build system to append
dts fragments to the device trees compiled into barebox. Device tree
overlays (.dtso) built into barebox, like the QEMU virt flash/env/state
overlay, don't get these fragments, so there is no way to adapt them
from outside the barebox source tree.

Add CONFIG_EXTERNAL_DTSO_FRAGMENTS, which does the same for overlays.

This allows buildsystems to adapt the barebox internal overlays for
their needs, e.g. to put the state and env on a GPT disk. This is useful
to align a virt platform with the real hw platform.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 common/Kconfig        | 18 ++++++++++++++++++
 scripts/Makefile.dtbs |  3 ++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/common/Kconfig b/common/Kconfig
index 9adecfd2e465..e2e7ff27d8b7 100644
--- a/common/Kconfig
+++ b/common/Kconfig
@@ -1473,6 +1473,24 @@ config EXTERNAL_DTS_FRAGMENTS
 	  to add dts fragments from outside the Barebox source tree into the
 	  Barebox build.
 
+config EXTERNAL_DTSO_FRAGMENTS
+	string "external dtso file fragments"
+	depends on OFTREE
+	help
+	  List of dts fragment files that will be appended to barebox's device
+	  tree overlay (.dtso) sources when building the dtbo file(s). If
+	  multiple files are listed, they will be appended in order. Relative
+	  filenames will use the dtc include search path.
+
+	  Like EXTERNAL_DTS_FRAGMENTS, a preprocessor macro based on the name
+	  of the overlay is defined (e.g. qemu_virt_flash_nonsecure_dts), so a
+	  fragment can be limited to specific overlays.
+
+	  It is not intended that this is put into Barebox' defconfig files.
+	  Instead, it's an external build system's job, like Yocto or
+	  buildroot, to add fragments from outside the Barebox source tree into
+	  the Barebox build.
+
 config FILETYPE_STRINGS
 	bool "Print file types as strings"
 	default y
diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
index 3b0e5d70ba1c..0f39497f46d6 100644
--- a/scripts/Makefile.dtbs
+++ b/scripts/Makefile.dtbs
@@ -120,13 +120,14 @@ $(obj)/%.dtb: $(src)/%.dts FORCE
 $(obj)/fallback.dtb: $(obj)/%.dtb: $(srctree)/common/fallback.dts FORCE
 	$(call if_changed_dep,dtc,$(dts-frags))
 
+dtso-frags = $(CONFIG_EXTERNAL_DTSO_FRAGMENTS)
 quiet_cmd_dtco = DTCO    $@
 cmd_dtco = $(cmd_dtc) $(if $(DTBO_BASE_$(target-stem)), ; \
 	$(srctree)/scripts/check-dt-overlay $(FDTOVERLAY) $(FDTGET) \
 		$(obj)/$(DTBO_BASE_$(target-stem)).dtb $@)
 
 $(obj)/%.dtbo: $(src)/%.dtso $(DTC) FORCE
-	$(call if_changed_dep,dtco)
+	$(call if_changed_dep,dtco,$(dtso-frags))
 
 quiet_cmd_dt_paths = DTPATH  $@
 cmd_dt_paths = $(srctree)/scripts/gen-dt-paths $(FDTGET) $< > $@ || \
-- 
2.47.3



