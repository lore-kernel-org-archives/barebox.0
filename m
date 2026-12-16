Delivery-date: Wed, 16 Dec 2026 11:16:47 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdm3z-002WmE-1k
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:16:47 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0D60720128A
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:16:47 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Xh0Ha7Mg;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RoRad6r3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797416207;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=6Ef9KqbKy0bzWu7NmQ0WXHXDWnF7Udl7AorTtt+2rEw=;
	b=g/s7Ai+ErlbASF9FF5bnUAwCp0wzKq/coLfIjYzvRf5CDFgOeIGK9jJRcb9FvCasdSm8Ps
	KNymTlAAWo2cGKovyODKU2SWtEQiDObPNc6YGToFfC1UoTSgl0CrnEGCZBWLMrurRlA9DK
	zoxIDqoIAGlOo+CUOuZn065wAAKch/ZP3y4J7Fb4or4zzxUzK29uqYIDsKkPSvgLydxr00
	ROm/o3KNph4Jmp8vu8jUkvQrBqkchoYgM2+dSr4YxggkFreBlP3Eb0MEj46FqkGN91zIEs
	lswhGWXmSu0e5tI5DPsZLoJ+Ak5dN1HIMTuwbgGVCwSo35kuWiM5Ga7OaLiqxQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Xh0Ha7Mg;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RoRad6r3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797416207; a=rsa-sha256;
	cv=none;
	b=N663ZcuVstdmYmrZb24wI12CA3+HIGmEFt4nOryAySA4oY/3Jyp8GQkGShexBYmAWEpQ+D
	icyIpJumEEFOOTTFB96UYNH/v2ULZ7qD4LXman+kL1D5bkwnnGGkh11AgNi7T58aNKptjH
	lzevuJsYyMNf16LYH6EN+T9SCz/AL+fPK2iLLi5Z6vfMw1As2yZah0efJnFQ7dyH3d3tdE
	yYOJnfvGcugPFKm1rciYSqwaigT6VNe3KdGhIJkO8g8Ds/4fJN1FXcRMMV4KIBvvuaBIw/
	DKSOTHP1qRJYfD68fHK6IHn66MnSpWcZgFRib79PHn0Z9Wbw7xkKUdNh7HAe/A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Ef9KqbKy0bzWu7NmQ0WXHXDWnF7Udl7AorTtt+2rEw=; b=Xh0Ha7MgltoHpV
	sclh8XCx0VTpoYyPkwmTWm/UgzpeFlcyB3eYNF/42waCVFKkENs2Mk1bbJskZXgA3t6PUlb4PJ/o4
	VEEZ9s7wUC67OJV/quGT5wYcxPGk7iNtGY1kvFCSUb4vxJX6YGTmc5vILHrtrWYXlhOwjsWDULR20
	BgKXHItgNkivQ708TTqNGwiNEJKTmdzcCLKiDjZC3OU/SW6HlOUtQw7iuSJg4X0m6cNzxa29VW+ty
	ufBkPyYNueUaWl4FGZQjm8S9xg1Bu03bvv13ADJ5BL2SBqQ6YhSFJCDW4QReaBjkR0j1fCps1P4Am
	mfFI2WpjbWzwr6T60+6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4r-0000000D5qA-3ewq;
	Wed, 16 Dec 2026 09:13:37 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4p-0000000D5or-3vIE
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:13:37 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5be4fea434bso1988134e87.1
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412414; x=1798017214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Ef9KqbKy0bzWu7NmQ0WXHXDWnF7Udl7AorTtt+2rEw=;
        b=RoRad6r3OkK1e/SqNBKnzpstiYRg5p1ANLnW8IAMKM+8rRBFBy9b9Ym315Nu5aYMGw
         LsURlS7naUavgDEQhSdbCZoWzb8IkEGT/y/jk/wXkrSMamgUUZHlhXa2AeGvd5n3q7Qq
         SrREjUIB+Jm2hTqs34VWsm/yiHeL7p/JKLa0T0Ka0M1evvfWdyLXIKEU+IyDog86EM26
         WNClBe1UUYCNe8Gm24cNcDBqCXYW948Hniykwx9Im0neDy/ogjQkt/2oCFAYtS3ovn7u
         AJ0k8Sjkyq1ivrBLV43ciXwsCqhAPJbz95BaJKzhvaDh9IJOTkj5FthdVv78H0keLcPU
         rHlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412414; x=1798017214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Ef9KqbKy0bzWu7NmQ0WXHXDWnF7Udl7AorTtt+2rEw=;
        b=1qbEGk5Bdx9I6gCbPUqGAlS1Jp7gWCRL5qJfXK/mnU4qAQW51TB9lJQfyXyK9ORO0E
         h1/0v8mxvOcFpsJAdz0r+4JNj/3ZVB9C6F0IqMIkAmwV+hyEq91Yslokht/QzRUdh0pU
         7uG6zXKCyjMhi/yqw+irR7Z5N4S9t/lxVOAnLLN0/YyUahWOmrTt/q16MMh+o5QPt2Wf
         dDFpGua0k5QtdgqdUVfx8CBT6POM3tnvzNWvMdNXOxjkyl0xmRbOGjqUPqTCqMGLLUjn
         Zw71q2EJYb+l7dgMZuNJU7fFQHes8StvjXL6InLAhRFnqNNYeVbRHwxPPgx5M+tInteJ
         ddhQ==
X-Gm-Message-State: AB4q+uEU+yRpripnOVUeHA324My3pUBEqeFe/NVy9/6nd9ATXjoJDPaI
	gtgdlG6hQil5Qh59uMW4lQAn2uBXRX+EFZ8xctK8ZOjEkKC9GHxjDonn93efnb/9
X-Gm-Gg: AZFdTZf7XrZixnErdWRUWC4I+Bbob2I+L0IlT46DH1eyMl1YX5q5/3LWrq+0XgenDgI
	R0clDShOgdjGSc3nVWOMu2NFsRTdFaVJWGAq+YfWAeUqMbazcOkbcqB2R8ZmY7c4FWG7ZZOWpvE
	u0TsmixIyJsqGuRYxnxt/Dqz7bIC7NIfVrhv1WXHqs+2J/664rQcapgdWRQItOSlGy1AOZ4eoz3
	imJ4Oy8YrJ8v81dKHB8HY91EGd9vI74sBtIj25a/d0tYQ5Q5V9cfTnbERxldbYZvTHGqy8mExyb
	7xftUEwIyZ69Yc22LxtFDsVS966sNHESHblch7H3lJ2Q07esXbb7TLggfD9Rkk3vevh+Xgr2vBV
	uAXfcFf66K0h7H+GoyXQJg9zQXE1xd8cWNWVUiUI3Oe+s8CKwFa7K4D6tH+HfwkvWUGB1Ez1oNk
	bvN9raVZOKqC7z2TvnckMHfHX2nxjO0DW77dtAwxERJ2waA2fpFZg6U3HKKLULfGrMySTTZZJ3O
	2y0wM4/Lx0CFuWVRwKJ+p6bT/iV72KE5dgsnqgqLfdQ2sn9EAsXpEt/rgCqrcQ1hMdd6BLjrjnc
	OTSs+0L3n1xrPDS5F9T6i57DWhhTTEEcN/qInnx0i/1KLLDrM024UqFWd8tI2ThZUTcQXyzgX3D
	CWbqdUkFUqF/ptIBVbsIovr4KZwaNyPupT0tM
X-Received: by 2002:a05:6512:10ca:b0:5c3:6228:46a0 with SMTP id 2adb3069b0e04-5c54dbb7fa6mr366977e87.1.1797412413675;
        Wed, 16 Dec 2026 01:13:33 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de993972sm5097521fa.26.2026.12.16.01.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:13:33 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/4] tee: optee: restrict OP-TEE to ARM
Date: Wed, 16 Dec 2026 12:13:15 +0300
Message-ID: <20261216091318.3844392-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011335_991269_CDB673DF 
X-CRM114-Status: GOOD (  14.55  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  CONFIG_OPTEE is a tristate that only depends on MMU, so randconfig
    can and does enable it on x86_64. That is bogus: the driver talks to OP-TEE
    over the SMC calling convention and the whole architectur [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:12f listed in]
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
X-Rspamd-Queue-Id: 0D60720128A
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::12f:received];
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
X-Stat-Signature: qxh7ujbiferpdynykapqsi4icazart3x

CONFIG_OPTEE is a tristate that only depends on MMU, so randconfig can and
does enable it on x86_64. That is bogus: the driver talks to OP-TEE over
the SMC calling convention and the whole architecture is ARM-only. It
silently selects ARM_SMCCC, which only exists on ARM, so the resulting
build calls into stubs.

Worse, it breaks a valid x86_64 configuration. HAVE_OPTEE=y is now
explicitly incompatible with EFI_PAYLOAD, as commit 567904d083a7 ("efi:
payload: be explicit about incompatibility with CONFIG_HAVE_OPTEE")
states, because the PBL expects OP-TEE to be located at the end of the
initial memory. X86_EFI is a def_bool y that selects EFI_PAYLOAD, and
select ignores the depends, so every x86_64 build with OPTEE enabled
triggers:

  WARNING: unmet direct dependencies detected for EFI_PAYLOAD
    Depends on [n]: (HAVE_EFI_PAYLOAD [=y] || COMPILE_TEST [=n]) && !HAVE_OPTEE [=y]
    Selected by [y]:
    - X86_EFI [=y]

and then fails to build, as EFI_PAYLOAD is enabled while the symbols it
selects come from a configuration the EFI code can't be built in.

Add the missing architecture dependency, mirroring the
depends on HAVE_ARM_SMCCC that the Linux driver has.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/tee/optee/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/optee/Kconfig b/drivers/tee/optee/Kconfig
index 73e77d0559..92174a1a41 100644
--- a/drivers/tee/optee/Kconfig
+++ b/drivers/tee/optee/Kconfig
@@ -5,9 +5,10 @@ if TEE
 
 config OPTEE
 	tristate "OP-TEE communication"
+	depends on ARM
+	depends on MMU
 	select HAVE_OPTEE
 	select ARM_SMCCC
-	depends on MMU
 	help
 	  This driver implements bidirectional communication with the OP-TEE
 	  Trusted Execution Environment (TEE). OP-TEE is a Trusted OS designed
-- 
2.56.1



