Delivery-date: Fri, 18 Dec 2026 14:27:31 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXzf-003FZQ-2J
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 30AF3205BD1
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=EctoR8RU;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lp44khrb;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600451; a=rsa-sha256;
	cv=none;
	b=KVvZRr7Vh81lo/FxUeFD+HSnZHSmG8hjSvcnh0T9ZZlYip8kNCRzREKqlCy2kEeSNMko+/
	fj+W4C+qpJKjycyZJrcTlRswujpNqlrVM8vgpWSHzp+q4pErUcKN1uMkPFxgsM2QGETnS/
	5/zS0RSNt1agTj4VpIE/ApkTLhPnJr+QUcM8BN8JG6eQ1ol56bZvx3LZkS/qRl7L0NnklB
	Sw3SiC4VsSR1gIUYpo/xN6Sr/XnTZDGkuvL7WHJb1Gv9v4uyZSvavonhKA5xoSrJqk50s7
	tb+A3a+t8vWgIZb1rLzF7SGTrPpSv5K9hvF4T4oUWbCA6FWk88iGLYduFtwV7A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=EctoR8RU;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lp44khrb;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600451;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=;
	b=HPds64NW7dxedLHNlZaJbxTzHxemV3TZXTBqK/Mc/FIhjQKKbemSONlVQHbNjyfZwWH8D7
	v1q+/F5nm1T9r2aK+YQ3y4934qJYR638c4Hyr/T+cLFygcGYsvqRshk6bn+pBINJHZtXZG
	uE/Y5IvKsdOm8OpEZ/sHBNB8IB/LMCh9EGS0edjjHLFTOE+kWaZDOB9H2ASrrRdHWOtXBh
	y0k5oELgQvASqfIEwzqibRWSYWR9PjmgVrFK25eEvkKXZqZynIDuDN0aGRbASc6FUc0OTV
	GqpWMWrfZBRV6IFjbQH77PN6e/v9rVhS+3/gmcn6iOE4J2cB07mbHZgJyxrIMg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=; b=EctoR8RUeaXS/u
	Ni8gumfPK0Lf+vbS4T6ogcdZn64ikhXXOVBnR+cybdvETi7xu5jbGrpQyocQDTbu73BFZTrQ73C8P
	Rgaa40xQBPwebKhOKAlIr7/WFy8891Jmyf947MJuUlTsRaVZfF8g2lFkdrcx5h6ixa/ZYYWZG4vDv
	oe/eENthGFoE2pSfGvAL7zS+ZTWU7PwbKY/BhVrIYHh2vaW2PAHnijmuc8KcNsTxAQTzr0s8eRRMr
	zOqdy6n+4sgZqStQ1RzyKGDrr2+ENxD00hspj8rESSOw0QzCBP+L+12Q6DYH5iCjdr+m6CRd+FgP3
	N+uWYc3sLCi2Ip/PspDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuz-00000002Z73-2lNv;
	Fri, 18 Dec 2026 13:22:41 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXux-00000002Z2R-1a9X
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:40 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so415471f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600157; x=1798204957; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=;
        b=Lp44khrbAfS3g4OuZaskSMkKZtufQuereXQgpm1RGeszcwNKZ6qSQzWIOXiNJ8qPmf
         ifD+eD694V6IVLaa051pNwVW3srvTIfemaLQINa6jE8329thSlTlBoHw/Y3WIK4ybB0J
         D+8TFWrUbEsSLJHHKHzkyu089bAz2pbTAXrJOaopGOCgEjwQRf8LqIG6XENRcBkLSqXK
         4Zohp8BFB+Q8yqFNqTzUJICtm6Q/G1HepP1IKJYVIZWCfVdlJG0KzjRQSxvEmz4moOcZ
         qNTaiILpe8oOVDF1bUosCqSYVm1pj8t7FljCKLd8bDp4Tsmna82B3BLQd2f6KkC/bW2R
         BOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600157; x=1798204957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=;
        b=GRottOomjlYVPNa6mDUzcOjGQ9e+pxPyT+MQeOlCta03a1aJlojI6uAs5GbZ5gUvdq
         Hk/T/AGJ58a8pL+DwLXgahYNYtJSZm+UNNlGsiH42XOsP08hfl7Z6UOYthRgrCQBwf2V
         qaZ4uoKlO8PVevB9evx550l4CiU0Dr0E8etTkGIPtj55B+ntHAu3wwidm8aTWKbRYgvu
         4bAcNZ0MaeC0QIgZq/y8vCauLAGNKquUTkRJpgClDVp0sbf9csfQiOlSRsxvscoSdtHl
         JQAXpsqHwf+oYf2NpuucO0XMu/UixzdvHBNgb9NX58DGPQM5Cn9tC/hexELQEGWCQqgu
         7CTA==
X-Gm-Message-State: AB4q+uFoAIDHqrkKw6HdUBJD+cuaJDh0u1sG5GWhufxikd4yOFLhC8t/
	4E1/oiJULb9X8ibeQNwpvMIupBjkZrwo+PXfK24+qCd7eguFTslcGo+lkPQxOfbJ
X-Gm-Gg: AZFdTZdrwqCfev6hQE2NBb8eHd79bBt0n9fzqrO5ZuTC3V1s9uAlgqmwtMcV+g89NgS
	YFt+N4sWyX6ja3O89qWDLRDGxBWWGr8U9WU1d4bCEutf3nDf064otPpS1Y2417lfycsDEqc8zre
	bzhysXYCQ6y5ujgo80JdPfsR5inZsUhXPd/7MoGrDPT5cESyRibDy2x6to3r/aDFBgPFCznG/l1
	ZJi8nM10ebnmwr6aEYMz5H7coHgMGcu1Fy5JeShT3O19fVKArb6DIaqLX0M8GCyOjGJxjdlunO9
	pvSLxx4buCGO8NG2pdxtF/ikCz+HSSaJ6Wm/RodZMUh1ba2GiJfAeLF7MYyzl+bbRB86eLxKxNp
	6l7t74GOREYJW0Zojiu2EPeQ7zMNNyb6nHRm0ST9CzVxlEaLTlQCKQMKEVmGI8UwiEijcGwLFU9
	WLZ3gubaQIzyAADpqlZV6g/9w11Zg0YVIYcC/2utDo1EcY2mtmr/Iz+91j0MM4ddrF9a4nRI+3C
	BXil63ZGX6KXsEakyHthUT7vrNAg6nuBZiDMiFPOZouTWwxDOJyDlrAC6Q9+uanV6gH7egxr+FY
	lruPj9dweSR4J5pPiAGG+q1HqMzYYdZDIxMNUBUdKyRKhMJEUdezvHAZh7ZgAJIyXIXGBKP3XFF
	AQL9Bi03HHxl/PDc=
X-Received: by 2002:a05:600c:c110:b0:4bc:3a46:f6e7 with SMTP id 5b1f17b1804b1-4bd98febda9mr111121945e9.3.1797600157384;
        Fri, 18 Dec 2026 05:22:37 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:36 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 08/14] powerpc: make the hand written assembly build with clang
Date: Fri, 18 Dec 2026 16:22:14 +0300
Message-ID: <20261218132220.1828138-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052239_675583_782D2A19 
X-CRM114-Status: GOOD (  11.99  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The integrated assembler of clang does not accept three constructs
    that GNU as still tolerates: arch/powerpc/lib/ticks.S:33:2: error: invalid
    operand for instruction cmp 0,r3,r5 arch/powerpc/lib/crtsavres.S:39:2: error:
    unsupported directive '.stabs' 
 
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
                             [2a00:1450:4864:20:0:0:0:42f listed in]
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
X-Rspamd-Queue-Id: 30AF3205BD1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42f:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: yhbbo6p5t9r8r9hhoy9gfrrbbuttkokr

The integrated assembler of clang does not accept three constructs that
GNU as still tolerates:

  arch/powerpc/lib/ticks.S:33:2: error: invalid operand for instruction
  cmp 0,r3,r5

  arch/powerpc/lib/crtsavres.S:39:2: error: unsupported directive '.stabs'

  arch/powerpc/lib/setjmp.S:74:2: error: invalid instruction
  bclr+ 4,2

"cmp" without a suffix is a GNU as shorthand for "cmpw" and encodes to
the same opcode. The stabs directive in _GLOBAL only marks the symbol as
a function, which .type does as well and which Linux uses since the
conversion of the file. The "+" of "bclr+" sets the branch hint bit in
the BO field, so the explicit form is "bclr 5,2"; both forms produce the
0x4ca20020 opcode.

Checked that the encodings of the old and the new form are identical for
all three cases, and built qemu-ppce500_defconfig with the gcc and with
the clang toolchain.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/lib/crtsavres.S | 5 +----
 arch/powerpc/lib/setjmp.S    | 3 ++-
 arch/powerpc/lib/ticks.S     | 2 +-
 3 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/lib/crtsavres.S b/arch/powerpc/lib/crtsavres.S
index b0fbbfc997..f60c574240 100644
--- a/arch/powerpc/lib/crtsavres.S
+++ b/arch/powerpc/lib/crtsavres.S
@@ -33,14 +33,11 @@
  *    the executable file might be covered by the GNU General Public License.
  */
 
-#include <linux/stringify.h>
 #include <asm/ppc_asm.tmpl>
 
-#define N_FUN   36
-
 #define _GLOBAL(n)	\
 	.text;		\
-	.stabs __stringify(n:F-1),N_FUN,0,0,n;\
+	.type n,@function; \
 	.globl n;	\
 n:
 
diff --git a/arch/powerpc/lib/setjmp.S b/arch/powerpc/lib/setjmp.S
index 7f4d041ce2..68ba12168a 100644
--- a/arch/powerpc/lib/setjmp.S
+++ b/arch/powerpc/lib/setjmp.S
@@ -71,7 +71,8 @@ ENTRY(longjmp)
 	mtcrf	255,r5
 
 	mr.	r3,r4
-	bclr+	4,2
+	/* the hint bit is part of BO, clang has no "bclr+" form */
+	bclr	5,2
 	li	r3,1
 	blr
 END(longjmp)
diff --git a/arch/powerpc/lib/ticks.S b/arch/powerpc/lib/ticks.S
index cea184474e..1e9d02fb3b 100644
--- a/arch/powerpc/lib/ticks.S
+++ b/arch/powerpc/lib/ticks.S
@@ -30,6 +30,6 @@ get_ticks:
 1:	mftbu	r3
 	mftb	r4
 	mftbu	r5
-	cmp	0,r3,r5
+	cmpw	0,r3,r5
 	bne	1b
 	blr
-- 
2.56.1



