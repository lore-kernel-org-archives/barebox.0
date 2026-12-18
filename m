Delivery-date: Fri, 18 Dec 2026 14:23:46 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXw2-003FTP-24
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:23:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DD7FE205BD4
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:23:45 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=T1ff+W+J;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JOpMIlQH;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600226; a=rsa-sha256;
	cv=none;
	b=aQunnjN+lnVk9+F0fxo2PXDjlZZ9zpADgPWEuqxOdIxVoziCwKG92c6yeRPoNYi2zUv56E
	RJC0QCduswy0iqinXxjaE+lAofE5DFevucmKWyRSGjFyFXVRDb8Xxk/MSiQMBZdFvZIV+v
	/CyjS8zXEE5rD2416NfibHQe0kXSyhCQSiCoidlJLJsrr/Mhfvep1ZwGtY1Rak5//SMsUs
	z3B98a9w9Q0roIXyX4cBPc8V9j7SMdNABC18RUj8ajFBUGQVaHyNDjwXdGM1+h+m0otNyr
	yY4yE4al2I37/u/auZWuIPbs2bk7XKb6RHCghOGkavUpXR0+echp/bUzJnzAoQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=T1ff+W+J;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JOpMIlQH;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600226;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=fuWy6OotOJ64rYD0EEJj6wASRPHOv5r/xKy6EMIDztM=;
	b=aIJz3rXDzTdtaxAD8u1Q002NRpk+Ja17bDmeAgmfLC/JbGcdEz1Y32UEk6wSqO29W3TxTs
	TOuXQTpS+aXlpnh93tsx9Nj0PuTgeMBSI+V0OmMLHh1TEaO3AB9jDPtkBiHhFjJWw+bZhQ
	RFl/ri7DR6foBjKbNcuGRqyVPZLclUFD4iKRInCOpdphHO9mJvcB1OK9HvXMbYq0DSTTpC
	UINl75NmxEk/j1nI7XNAUk8QNjVd45dbBWd4qrZn5WjtOWwtF4ZCEo2j0UcF+segDtAt6R
	buJaeiltK79YxuAbnO+zsOWIY9c80BLdVXIAlH5ynrNhpGz+oAuxr+hTexaxSA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fuWy6OotOJ64rYD0EEJj6wASRPHOv5r/xKy6EMIDztM=; b=T1ff+W+JTij7Ea
	A5IhPasNkcGlMNzhtw+E9uniip3d7eVxjFTIW8VxU4yx2LjId+X/1Cut7KQECCea0DWgBNSFUMypb
	3bJM/WYZ8jW/Wov5o7VywaZ5iIJdQZZsAg4up307WYWDc4q/k7drmzJasbfgrj5xoNrkZDbPDAeKM
	EhAySfJc+oP30+nR7sp34TrxkwbSploJ7oZDkO8mVVPlbHQMfhAwVeSPAr0aGrSRgx+bakB9DO+9B
	fT4J29RTpwxhNDIdSmz5N8737+9PI2wj7leWyd+sAuWXO9L6V0B/r0cBgmqJtXeycYdH0i5pTs7XE
	pvbkJbLTJwVFwOfQjVeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuu-00000002Z0y-3tvR;
	Fri, 18 Dec 2026 13:22:36 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXus-00000002Yxz-3zpj
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:36 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a9be758734so1174748f8f.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600153; x=1798204953; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuWy6OotOJ64rYD0EEJj6wASRPHOv5r/xKy6EMIDztM=;
        b=JOpMIlQHlNJSWczV32n41NfB1/W9dffQLHdMIit0FyYmaTl90OSuH4x9SR/mcqLfqs
         wVNMvBW/vrIB1tPfzQ0xo2GyYx6PPtXR7JDh6ZXF3XEF0ck9SsDmAtwBEuYYgSB2jcdQ
         YEso8kgvPMBNoq4HVkiZBPvrf8pxbTDpWRMVTw/yeB/GBobeiOxOeDV1ixsj2mNqpR8x
         gkVkaKu2nzBYd52pep+V3KnY/zgZzUFTcuq9LKPZQAS0Pv3KklsPyAq7z9K15yqQYRep
         bYCYOwh8Fx956V08RIcScZ4H0LlEd6M4QjpIMo7uxAjJ0Z/hZTTaQU6sVQi/86Qg5AUN
         wGCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600153; x=1798204953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuWy6OotOJ64rYD0EEJj6wASRPHOv5r/xKy6EMIDztM=;
        b=QG00vPfwEImQcoJ92R9ufKZL0GLzPhLvnPSzrN9cTZawXrZtSjJ1e+HK0IU2qFUx21
         DuR1krlk3W9d40MopQ2GbqclNvOE7qpR1Zn89UJPTgHu5Ny8hGrQIgXUdnIB3jqAuwgB
         YUbbTaZRafPrk31pKfFOzDj6Mo22p93BMaKL7p99XK+YcYG3K84sjZIZ+1LzPNzIrJpK
         nis2gtAHPVp7MWO7VDxrxbK2Y+ULRniygFm3lWQ55CTYaHjfwh/mlwV0zSH3l+T1iAV7
         gWpyVbji1b4TC3vKLVi/EjBrlrpHh6G+aKeb7uwwPk792VG/jrVYCgtp4HmT7m6dJahM
         6xog==
X-Gm-Message-State: AB4q+uHrLN8R+1r+tvTivO1rwW3eMJ+RFR3g7ZJmWBjPCkohDugfUuB1
	Mz5p0GXzU1Pt7DGmu9Vppbd+CwxhSTWLSPYcI6fSru1iBA0N8dsaMhvUQW0qVe9R
X-Gm-Gg: AZFdTZc+m38tNRf/SItmojxFMlromVH6kY4nDF8N+hY8Er7tKRv1V2s/fG4Cw17I3cD
	PNsMKOJO/TokzMIDOw/CtHQAJh6tTPVMwZWYyWTPh5uLc2MMrqtAXAs9fqx1h56AHHlHxceiLdP
	tCDkTfY36cNJ6J1R5bglMt42QoMRRj76Oi8z1SVsrxQWV4hLlc0bnxA84wHOMIPbCFV4vg9kYEO
	/nTSTfPddFihnRL0K5ehTZCdoJhIOfXBNeSXWWQIYk0rdwaIk3iF2Okmgp5m6BO4Bvhzjep40C9
	Y3heDQWt0wEaj437B9dC21fK+LdrF7NjdcKaNwBlHrOCf4sJkxw9FCNjGDlhvieGLSVcis2IHvn
	TXgbJz5MnH4F2aSWoWUl2LuuJaI28hcB3D3wwwokCjVhYYQzxxk2KlAhWZ53bgnvWdoISDWu5jj
	A+yravxG4+YNf3vOM2UixpWdKqcIqNknQOstZ67EwMloOdhr1inRncBce+AzBiWANK+zbGnhWgF
	2Yefyt91vl2H1FR+j6mGWJEb9iBOpvHIu9RNiXEywbseqAS/7obXwgIMgrJnbozWC053tBPN8Yl
	vvlVw3R4XhbFgGzmnfmsq1i+rN2B89Pq7OsOXXbKx3CubGokzqRmxqI0lX8nZlRkUTluEi1AFYX
	vBK27AA9bF8l/ug0=
X-Received: by 2002:a05:6000:2307:b0:4ed:d73d:654c with SMTP id ffacd0b85a97d-4edd73d66famr2327853f8f.8.1797600152822;
        Fri, 18 Dec 2026 05:22:32 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:32 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 04/14] powerpc: mpc85xx: use the canonical form of cmpl in start.S
Date: Fri, 18 Dec 2026 16:22:10 +0300
Message-ID: <20261218132220.1828138-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052235_001856_45E1E504 
X-CRM114-Status: GOOD (  10.71  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The three operand form 'cmpl 0, r0, r1' is an old spelling
    that expands to a word compare against 0 in cr0. Gas accepts it, the clang
    integrated assembler does not: arch/powerpc/cpu-85xx/start.S:353:2: error:
    too few operands for instruction cmpl 0, r0, r1 ^ 
 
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
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42b listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: DD7FE205BD4
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42b:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 8z65xc95f63tdtysu6mitu4kxs8kifj4

The three operand form 'cmpl 0, r0, r1' is an old spelling that expands to
a word compare against 0 in cr0. Gas accepts it, the clang integrated
assembler does not:

  arch/powerpc/cpu-85xx/start.S:353:2: error: too few operands for instruction
   cmpl 0, r0, r1
   ^

Spell it 'cmplw 0, r0, r1' instead. This is the same instruction with the
same encoding (0x7c000840), which was verified against binutils and lld.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/cpu-85xx/start.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/cpu-85xx/start.S b/arch/powerpc/cpu-85xx/start.S
index 217c42f99f..f8e40d19da 100644
--- a/arch/powerpc/cpu-85xx/start.S
+++ b/arch/powerpc/cpu-85xx/start.S
@@ -350,7 +350,7 @@ verify_old_ccsr:
 	ori	r0, r0, CFG_CCSRBAR_DEFAULT@l
 	lwz	r1, 0(r9)
 	slwi	r1, r1, 12
-	cmpl	0, r0, r1
+	cmplw	0, r0, r1
 
 	/*
 	 * If the value we read from CCSRBAR is not what we expect, then
-- 
2.56.1



