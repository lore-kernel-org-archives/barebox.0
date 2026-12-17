Delivery-date: Thu, 17 Dec 2026 16:47:15 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDhL-002wgP-19
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:47:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B85C6200563
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:47:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kypMkClt;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w8OaUeWo;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522431; a=rsa-sha256;
	cv=none;
	b=cdMk1ne/d1b+bSYtvl6xHm/ocNgjjKaev6YAn0IwrvzazPCre5HAr8r/790UDGnq+khzFl
	NbddE1c4hzZV9k5H1AmWFN6LUEvdBcnvciVXxRX3tZ+LrR8kdmtpb/yJs76qFseQToBjGk
	PExQZbZ7G0iFIdIDyDtnWT+obtf6Dpk6qQm0bUTMb4fSPoxobrPcfgWxZBVx1dA3XAytOc
	DdfyYeOgDjnJ8CMt+lwziGU6zi8sDhiFTE3nVYHRHH3WvIGdFf0XSNJy9pc8Sm55s04F/C
	oddm21AMkCi7boUnH+vaFKfuMYO5U3DKPQ9BZK/K9Kbc7QDyja/Aevz5p88crA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kypMkClt;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w8OaUeWo;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522431;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=;
	b=ZS8Ruiif+a25GUHVhR8pBCuh2GgBKyFVdqa8Qzm6pOGwEpEPeXNBxZnV63JNgF+RhU4Nub
	UkcXBJLWvf3FY8yqzh+GDWo/hYqtuhFo8d6sRwB8yN1UUbZzhPVPyhbRTDiAIyaIRAkwL/
	fItW/zs6Z02EtBb7Zg46BykdOm/3pXNIHg/MNJ2B0OR97iRgM8BMviF0/lznXwtakB/Qt5
	g5BRaBI+WwG1jZax1acG0ph8jNhPieb1DvKedK96vF9qmWnHLjeNw1WZWsiw+e+BfReUAA
	OvGbrzR5EQPlR77dd9llWsGrH+I2/GthwEwBB1nV7ylEAIKzyQmv5Hwz8h38KQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=; b=kypMkClt0g97eG
	DkA2mlndI5L5gxBOJ1AtWFl/geK211U87j3XUJtG33kDb6VvScoBIqcP2ijc+swM9YiRDdkfaVqkk
	8xovTOXhIwmADvhaa8My+XGlzlAu3IjJ0IgIDX5ti2YvHj8UsGSK/oFVgbU3t/jQ/HocRpOKfDsdB
	Np3RE9VcqVEPiqWwxtrjCcJrSqrMQkzObbnCHLOxP+vZKPrLbH4fhuf31gTGupo4KUHEop00+kOZc
	1EegjRUOwZR3UOFvuzxIhro1v6Rcz5C6uNWNSXkjODkWnOcDCPNEGJr2saqRU7Ipkr60a3rXIjBB6
	FdgF+wOVztqjJVaPL3pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcL-0000000HEEX-2PHY;
	Thu, 17 Dec 2026 15:42:05 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcG-0000000HEAt-1PnH
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:04 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so7953555e9.2
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522118; x=1798126918; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=;
        b=w8OaUeWoH+wlKCI9Fj4WJyqV2LxYQx5gLH2maAeUt6al1X73UTj0gOFTh/91e8pBgX
         2orkUAsXT/0JLnsBs0wlaTC9NP8xBhOZtMkKJSA62k9oNOi/HFZQgfrhOktbMnXMGDYd
         DslChefOW1NgP2+sGd/KF2q6ap9q6Ax7p9sUaxQ//NEzpCtVvyrVEePyhI9ItkY/uegD
         RoynvSjp74SY5+f9FV4pzJTQqBog2nyIhCJNftbq6T8WXER52YHs3lTFP8Ptn3SWgo12
         j73WwiFQy0dtRZHiwWT642EdnNHPkDiope1Egn5VmpjiS/+AEK5EvFsR7zRGyKtpTw8a
         saFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522118; x=1798126918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgoFzSuq6leMG8m3/kO09iYtLRVXCU9wGITWIGYhQv0=;
        b=V0rEpAjOEqDBDk8CjxwN2q0/ju4pW9UzSEbkwPjLxupAv7wKqQbjBD8KvERc6OTrpd
         w6JQgcDMTVVDb2D+kDKQyXIj0iN6B5gg8LCDH/ov6o6layf6VV5pALJbVfOUv+JZWAFa
         B2NM8n2+VfHhliBNSEz4ouXW4QjYQ1tw5VOXsN5D08bbiff7tsFXg5DMj090EKK/JnQk
         nFpA6pYspdG4IG67UkRJB5RZfJdYUC2Bpt1dgdCBODUjJosCqbCsu+ufk5jtY8pS06I9
         2DU2iQvz1VxY0F2/e6MqN8wu+ysEWhXwt4dHyYyyzaEOLh/qa/TBkQPQkgmxXFW5VqTy
         FfiQ==
X-Gm-Message-State: AB4q+uGds/2Bh5A+JbPjxB+/KI2EZuGgphS27JAF5Dm3f+z+QOhAOjZF
	5z36Y3nu39hpQ5zKi190CmqbeZGYiyHLfpcQgNTZ49ylVzWw+D+TA9QMdka+TFart1o=
X-Gm-Gg: AZFdTZdNJT70Cgdq+irbZo1bD2PBM0+8uuxgRDx4ZAunGOFZR8hwQe+JaIVTIrzAY3V
	YMTFWqmtxafgmHlQagn6I3ZRJ1Z7SzvKzRmehz4X8MRLskgOIvcZBdl/mp8gsWMI6hcuZD/USlJ
	VyRIlzXgXLLIdWPSeqZdi/bDdB0CxEfym8fW8vjWBXbH9DJSOBedP+7flPFjnZq3slllBuXyeHQ
	QbfSeGoX8GmrouK5KMHogdcnZsmpX8MpTcGgSRMLYcwQKXJXIS2izK6u1dvVhxR/yUp+1ul8ZX9
	iILh/XAzMbSjCUomiz84Z3M5eYPuWcOSQ5iYgosISG1iOvUIP+QlOjr0owBDsX/1Sqm0xNiP0VQ
	N6OYOgz1IdxPKtrSpOFiRsKOKlkrt47tO/Awm9TpHwIU7fSRppSeQV7rr9mB16xsOyiXXuAElGk
	TAvNNLcs5+ORv6zZzQ6RzBVTYNvtNaghx2bXBpO2cw6GR3/x+Hgndl0cfr15swQtIXB0rmNeMzj
	rJAWIt2xV8APuADP9bU9FMBLyRIWCm1GvBb62rZ2DC1NAf4l1wF+SmsUbsb+CRRPXJSpKMvsqzU
	bc179IL9ceW4/f5e3mOop5LSSWv+yz8N3p4vJVnJ56n0YgFTqxPZgVAZ08nJhOFCMpCGSOYZhAC
	U3hGccs+R7ahymTc=
X-Received: by 2002:a05:600c:64c8:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bd9e0e58bamr36401335e9.33.1797522118234;
        Thu, 17 Dec 2026 07:41:58 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:41:57 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/9] powerpc: make the hand written assembly build with clang
Date: Thu, 17 Dec 2026 18:41:39 +0300
Message-ID: <20261217154145.3859463-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074200_401665_4F54CDB6 
X-CRM114-Status: GOOD (  11.44  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The integrated assembler of clang does not accept three constructs
    that GNU as still tolerates: arch/powerpc/lib/ticks.S:33:2: error: invalid
    operand for instruction cmp 0,r3,r5 arch/powerpc/lib/crtsavres.S:39:2: error:
    unsupported directive '.stabs' 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:332 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: B85C6200563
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::332:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: y39jpfqi8gx9mrszkgktf6441gnfz4sn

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



