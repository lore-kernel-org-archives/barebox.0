Delivery-date: Fri, 18 Dec 2026 14:27:33 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXzh-003FaI-01
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7C3382029FF
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zCJvstTF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="h6T8kP/L";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600452; a=rsa-sha256;
	cv=none;
	b=ewJg7Z7xqOJqk5PfbaQzR3adMn6h7R05Rz6pidA/rY5qXXHeEKTqkvOJ/nBGgzwg6H+5js
	BEEIlQa67Xy+y02q/GXBx2faRTLfgjQ1uavLkKuv6+aJSHyI8xzu35pvNhi3aJIxDbSJbR
	zmu1pk1P2x37UAH/Q60Zkvi5QCCMBGX8sWwd6HrlYnTNUI9gZD+92hWLfkdhhyfnl0Crz3
	JNPk1JWF969jpkASWqtzhQt3FMiXqqftgS16N2ajrWYTmD+kkZP2YB6VcTYmr69xmBnP+v
	3/ZfmOidQRqqtn48C7+D9Ps5GRqeHe7bEMBRH7BJUQe3+/sIx0v3PKtl6y0Tkg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zCJvstTF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="h6T8kP/L";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600452;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=;
	b=FrZ45MkXNMaxKJOw48EKd0MV5K5u5cqeSIM5X4GSNh5oMLgsP7wDD3LiDG2fks9Jqt/hQA
	MUD29TUjiUYYdQ0aTQUjOlsx5Mw7EgH6yfBtz1rCa31by21BDtxkjaLBBarZbDhD78IRgx
	a466s3i4wyqhi5z2WXsnthUL2tFVQvIp6uTi3zmXwl145KTce8QYrObP4ZCH80VfWgmL2Y
	xxA1Oc8cK786wuLyO8yaatcMKR9Y3ZE3h2j5h6wl2pdhpCjSXsojLv1hXAzbMVdlZGINEH
	5Is+L2oxAXzWEOMcd0EIgkPCs6wvy3pJQPy0b1E/bg+FZOCk3Kjo723MsZtKOA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=; b=zCJvstTFBqLa5S
	VURiCgKYpuCeSjKO2P1X7rf0BrdQg8p7yjF7yijPIlwViEx/Czx5LkC2rSqQFvX14Okw3/HK+AlHa
	IQ+q2CsboyPwYZ+F141ztt71fhmYOH3LuXxfN4qUjom0z/oFt8bSav8hF3pyLb+bd5Vfb9sZOIdN1
	9zwhrEZxNMHKNUhVl62Va9eCWjTFVF7CKYilIPFKmCV3To8A2EHUTDEPaTq91eZAKRO/jtVHvWvjf
	WJo5kO4BUcW2lmxkyUOX5K2IDaJYLGVZmsNGZTiHn/lF0qkuM0tY6Dp5i1I8/FeLHO/7P7wgO/djh
	hNtubJwmgpYMqh8GSmcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv4-00000002ZEI-1kq6;
	Fri, 18 Dec 2026 13:22:46 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv2-00000002Z9I-0bnl
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:45 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so2346789a12.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600162; x=1798204962; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=;
        b=h6T8kP/LBfflxW3J9PsBWx3/OdTwV62yka1isgZ1XFzljFhNXecq3Xoil65yf8JyHH
         QKoFH+fP7MgnqdHhczRvi/yol7RrNbqd4FH390WfLzIfs43ZXFe/lOKn1wdKiVIfSCn1
         e3WKJJ+1akZnGyvW1rWzbRax2Nzi9iNl8rvdAVlR8JfK4tfGo06XYV37AsukKhN/2oug
         4BciSKTfeoFG1RqLzW3Ds7uN1Q+GtNxTCBSsbuofidleJug4vmxj/6HD4QQPhr42Xq/9
         Wl5Al8PunezNWRX1zIJdBFkkTcbRSxaH65kAnJ/8/D99NnAk2vGI9N/30/RAUaPGjQTH
         ra0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600162; x=1798204962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0tEEayV6rSbOfRJ5ZY+ZB0wN2y6zNpKsS+Gmya1x0w=;
        b=SdmAcb7u/j2CccZNtpWTRlAXi90oTCKR0CFCh4aVh/71p0+soURvbeWSzLdmojHjIs
         3d74WBIWuedh4a7JBQYMO1odTsS1qE+GojbIElsqzngDwMbKVTWxDiQ+ARJVKg8S90gs
         4GMxvcsC8MToESN4v0nRqdK4yr7eMWiu2qSu0VFEYxII7y7K/+ae4l5DBfWx3QERw9uL
         OVfb0601MeEws//qpxXaWoVvt2iJWXJ8aaaTzoaR9pUpLQC6MsP8gWEFP4FxNtAItx3q
         ZtbrQuU3Ndn4v8NrRsPAmBKRYKDMhpZS7WLdHaIul4jJluCb5zWCVOOQ8rZAaMuKW31z
         zYqg==
X-Gm-Message-State: AB4q+uG5zyxji8Qinx/lHT67SAmviD8v9Zgd02Cpr/t8gjbon1XRu7Jo
	mvSczpQZlcGe3kELeWiGA+uRY39QYmunbeB5+T5x04QFIE+e3NxDxhqD3IpTuo/a
X-Gm-Gg: AZFdTZckWTSqjP8xZUL5Fi1WfAx5lRHKQwlMjrksRD+gmbYVChMfNWYFWJdYqC8o+H3
	EM9tqJOhqWr1RSEqK+hSuP2YaN77CXvPmO14MN1tisOghcRC5s5MeUuXoSO2Uk35uVZ1vhUsMrx
	mPAfOxCwnG2/qXG4DfUFxXKoVm5mgkYc4vJVl/m5kRQrp6x1RyPV4XMMTiH+oxHpTlRWV//96/h
	I3P+y1hReQ2yFNb9hhxTWKA18W1O53uT7cyhVJ7cGUke49EQAZbc+w23e/F4gtJe8wwl9EWLNR4
	tHCnAE3gUEpWmu6bWhGhimB4HjqEIYfJl9jW1CXD5POGzhwN6FK9dySYNnnq5fKrAIasDK9UP1+
	CJMK5/Nd8dX2DAf2Fq0nzzT82R7deNSDbucWtyJHMOn4J3DycqCkDKq7oeSA32bMOtJDqyt/Ink
	Z+lFJ+51ybKysj9dmRNFLNTwryuO50xNsaIE1oUAq3KEZ11ctOlWoEFE3H+wgoaP38RzurK1Kok
	ULfWrhQavx+kZA/kMwfOfjmrqo0B3MrAWXbqmLK6IdNKOGqV/qCwrYw2JU8VZxOUIAbADT35A7a
	fwfb60oCCrtGyninsl4JV5D9c3pj5CImzBwAArZp5kPV4zUazhx4bLZpyOpYdpCA8MeD2JHqp5/
	cfjnjJ/r4FxFT7wc=
X-Received: by 2002:a05:6402:194e:b0:6bb:9224:d502 with SMTP id 4fb4d7f45d1cf-6cb3557caf9mr3281173a12.37.1797600162239;
        Fri, 18 Dec 2026 05:22:42 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:41 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 12/14] powerpc: name the entry objects for ld.lld
Date: Fri, 18 Dec 2026 16:22:18 +0300
Message-ID: <20261218132220.1828138-13-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052244_200792_B7906F7C 
X-CRM114-Status: GOOD (  14.09  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The pcm030 and mpc85xx linker scripts place the entry code
    from start.o, and the mpc85xx one the reset vector from resetvec.o, by file
    name: arch/powerpc/mach-mpc5xxx/start.o (.text) arch/powerpc/cpu-85xx/start.o
    (.bootpg) arch/powerpc/cpu-85xx/resetvec.o (.resetvec) 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:52b listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 7C3382029FF
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	R_SPF_ALLOW(0.00)[+mx:c];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::52b:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ywsjb7fdwsoqgo85jcmy91wd738zhsat

The pcm030 and mpc85xx linker scripts place the entry code from start.o,
and the mpc85xx one the reset vector from resetvec.o, by file name:

  arch/powerpc/mach-mpc5xxx/start.o	(.text)
  arch/powerpc/cpu-85xx/start.o		(.bootpg)
  arch/powerpc/cpu-85xx/resetvec.o	(.resetvec)

All three objects are listed in extra-y, so they never become part of
built-in.a and never appear on the linker command line. GNU ld loads an
object that the script names, ld.lld does not, so the images fail to link
with

  ld.lld: error: symbol not found: _start
  ld.lld: error: undefined symbol: e500_write_tlb

Name the objects with INPUT() as well, which keeps them on the command
line for both linkers and preserves their placement inside the output
sections. The QEMU ppce500 build takes the other branch of the mpc85xx
script and has no boot page, so nothing is added there.

The selection lives in the architecture header next to the other per-
machine definitions, and it is a macro rather than plain statements
because the header is included by the generated .bbenv.S as well, where
linker script syntax would reach the assembler.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/boards/pcm030/barebox.lds.S |  2 ++
 arch/powerpc/include/asm/barebox.lds.h   | 19 +++++++++++++++++++
 arch/powerpc/mach-mpc85xx/barebox.lds.S  |  2 ++
 3 files changed, 23 insertions(+)

diff --git a/arch/powerpc/boards/pcm030/barebox.lds.S b/arch/powerpc/boards/pcm030/barebox.lds.S
index 1d7a8ac317..a0466419f0 100644
--- a/arch/powerpc/boards/pcm030/barebox.lds.S
+++ b/arch/powerpc/boards/pcm030/barebox.lds.S
@@ -19,6 +19,8 @@
 OUTPUT_FORMAT(BAREBOX_OUTPUT_FORMAT)
 OUTPUT_ARCH(BAREBOX_OUTPUT_ARCH)
 ENTRY(_start)
+
+BAREBOX_INPUT_ENTRY
 /* Do we need any of these for elf?
    __DYNAMIC = 0;    */
 SECTIONS
diff --git a/arch/powerpc/include/asm/barebox.lds.h b/arch/powerpc/include/asm/barebox.lds.h
index 1b1e7d0dd3..af9757f338 100644
--- a/arch/powerpc/include/asm/barebox.lds.h
+++ b/arch/powerpc/include/asm/barebox.lds.h
@@ -4,3 +4,22 @@
 #define BAREBOX_OUTPUT_ARCH	"powerpc:common"
 
 #include <asm-generic/barebox.lds.h>
+
+/*
+ * The entry objects are listed in extra-y, so they never become part of
+ * built-in.a and never appear on the linker command line. GNU ld loads an
+ * object that a script names, ld.lld does not, so every script of the
+ * architecture has to name them. Which ones depends on the machine.
+ *
+ * This is a macro rather than plain statements because the header is
+ * included by the generated .bbenv.S as well, where linker script syntax
+ * would end up in the assembler.
+ */
+#if defined(CONFIG_MPC5xxx)
+#define BAREBOX_INPUT_ENTRY	INPUT(arch/powerpc/mach-mpc5xxx/start.o)
+#elif defined(CONFIG_MPC85xx) && !defined(CONFIG_QEMU_PPCE500)
+#define BAREBOX_INPUT_ENTRY	INPUT(arch/powerpc/cpu-85xx/start.o) \
+				INPUT(arch/powerpc/cpu-85xx/resetvec.o)
+#else
+#define BAREBOX_INPUT_ENTRY
+#endif
diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index 748ea5ae03..4220d52eaa 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -29,6 +29,8 @@ ENTRY(_start_qemu_e500)
 ENTRY(_start_e500)
 #endif
 
+BAREBOX_INPUT_ENTRY
+
 PHDRS
 {
   text PT_LOAD;
-- 
2.56.1



