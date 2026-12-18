Delivery-date: Fri, 18 Dec 2026 15:39:46 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7a-003GdZ-10
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B3EBA205CAB
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:41 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="fd9Vu/oE";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Es/+/qj4";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604782; a=rsa-sha256;
	cv=none;
	b=fRh+mfEfuJFLaCtobANhjdjcwjXelJvUnK1VFtL3M9RaR9xsTves64deu9/JDpWD0n3h8v
	HIzVS6Q/bAer/y0anzZP24kU9e+bdUa7bIMQ9JodTE2rQLEVfzhx5TUvVaVYibP0lO5lWn
	7XHHhYvIsjBSbtdaz799nBZkN8Kwe2HuMQwhkO7ILUk4fGcqt3m9NbNQEgTdJD9g1l0+g4
	EgPOG90scR7u/CEg9ULVnY0Gk/DrqEunRj7J4FGhcdW0pVnuNB9b45ltDxWSitCYcfQiFQ
	DN9JUbtq1hmGADu9GQuHwlo9ZhffpETuHLV+CSvav85JHWATq00cMvKFXe8i3A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="fd9Vu/oE";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Es/+/qj4";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604782;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ZHEW556FWxW1U0GK8K1qUNAjtZGCQdOYb6vxSWqNK8w=;
	b=L+aF7WL+VXq0fwlV9nOYUavRz0bKFCs58blufKIjOU9stuMdyRORQ1wtNpScACLsNx6AjI
	GkXROpKoScLblL8Vw54KvStWzVOuFQOxxlPBbeY90f/V4vMcfDGeJ8LWt6/1z9hMmrds5B
	IQ9mQ6kZeJLOA+d+VDGi7NMEtHxDJVDr6TXMifb+U7hFaNdLCJ6AcxOUlkpl9TPh9z72kU
	Secv4Dc+g6zH/hB55R3c7ByBh2thJPWo4Zdlvi/akg/IDIoC5ab2+lBD5G3ZnUxYkiHEKf
	Hs+qedagnZUY1gzMLFrCxGdEMgXT8Fvw7Dd9ibB8jOcFkGbC6/KLQWtjs6Besw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZHEW556FWxW1U0GK8K1qUNAjtZGCQdOYb6vxSWqNK8w=; b=fd9Vu/oEI5qZN67IZGJm8B8I4K
	+xQPQmb+lHmpNem7FhkXtvd90aLs17mDD2oxsaN19gJvv+N+7/0oOFd7I1QbhnBII3utOIQ6qEHK7
	Da4XWgeogEie4i92W+qmFlda8S8mwt2Dk+tOAB/3l8pWBYE7zm7Nz7wp0nY6m4WdK1wGcbx95Rl4k
	XfCrunXOfLWSd07q0J0j6pAcVD/E6ZEHQ7dUw+8GgBLPa89J/L5EYsf06AOdGgLMQSaQx54goWIii
	EdsbFvQSopjn/VOpvlDVYmcTi7HmAIwTZz2A8wm3GKfvnVAFI1/Tc3D1ErULdO0fCtIC89L/jxeSp
	xpUiGUWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6O-00000002n7a-1WIo;
	Fri, 18 Dec 2026 14:38:32 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6M-00000002n70-1K0p
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:31 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1023316f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604708; x=1798209508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZHEW556FWxW1U0GK8K1qUNAjtZGCQdOYb6vxSWqNK8w=;
        b=Es/+/qj42K/0UIDkBUgM+ZTBWRcR1Txum4R5/ZypaBMCpnUqskDpS+n0Cfc13Z3Jfe
         B/Nv0jELcNWG/6CpvgfXOGP5CnEEuAHhxRjHpF56r+tB9zh0t6txa+JzBNJNjbMaFR5Z
         Tlr0L3Zx9BuXZStrgWFUv0IqQ+dv3zKb8GTjgVQI4j5PtbCF2OV7QUPuIj1/UrqEkeBj
         h6DoRlgFBLKBFSXEGjK1dFX0ku89xHR2ZBcHaHiR2UH+giB0o0aj7uSysQwe69ANgmbx
         cIncPnyuYhg/RKSTF3QL/SYmOuHaxPp2JtcK3A4aJ0eQSWCYRWlhUlU9XK9g/bfvXWyn
         3V0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604708; x=1798209508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZHEW556FWxW1U0GK8K1qUNAjtZGCQdOYb6vxSWqNK8w=;
        b=Ze2be8++mluNUK2IBRFuIbhAzJefdUKaIqCyKej6JAZZriYCJuDa8u3Kwn1iukM2Gu
         It4+0jkXCQLwUTUkwiDI5H3CYCPfsF5wUwNCFECNtUuwULYvoAyGN0EMo2hUFDA76cG1
         UL0HZ/1Gt5ZW39EhSRz47IrKoGr0vsqy1Y7wC2uFq0GXT4n7uYrVThQsflzGRei9kYIu
         C1sjLgt4NE5ZGN/WkFUzjGYZgIx7/hsdRydg/EXelPS8JyfFS+O9sGPuLhDWKCaJLd17
         1K6hjmsmbFNi1nFwwsiPa+8ZJDGCOfuNWidA39jbLzcJzCMH+HkF37RRmNu6TQxV7mIw
         A++A==
X-Gm-Message-State: AB4q+uE+R3Qgz7/p4etY076i6hMdSEz2iE68VBJVdlNzczCy8iIh5A00
	Z6cUEX+bQOQlZKjoOfw0ON1xg5J9+CPhNtDEvGvW5q9UQRh7ExsnRsUdPgh4OAvl
X-Gm-Gg: AZFdTZd7I/sk6ZAV/pNNs1HXvRuaG5mCOVAPZEMF4I6l85Faryqf+BCvV3eiVT7WO9i
	pLIXYl+o4GTVMWF4l8jfTCIODcDVksmnttEa0dUOByEQZtCUQi3bJhnChjZEuI6Ep/Kz1rmIJ6q
	SnkkXt/sEGw87l5jEGesPADBP1m1Vf7drcGF2vmNBMgQMgx3X2S9dhXqXkV4CInR5adB0x2jv/e
	VOnGAXbK24mpui+pul47oCAfgiiNVZHWUbzBPukO6xmKO6bxxAZaQ0/bnd4qmZBIUO/K6oryTDA
	JntE0I0Eyyq4Xe0OpqEiGhhuaWqN+n+Rtch7qZXcp4yUXHeppcud/Q1wuhONGPZCu2J1TKVQhKs
	iK9SjouSHLIN5NcQDCM3NTLhI1ucms9O9lT/GmisRwz6Y+FUOUAGjWjOgSLgVfOxlt228h4GPM1
	4S8YXfmght4EOmRb9j8yg30qLKfhCG+6JSW5lMaamvye+D9+oJr4D7wBT+wO+tyMxzLgN3M5rRt
	6bdwq9V+4GFUTdBZq4sPGcSJ1yGMB5AiL0A6okWty/uBusSwhrDSwyb+EH1xA59JJdbtsLw5DPX
	nR8m8WO1OrrbhLcn+QbXw4OYVGzqIgMXkC4dWhB6H/phgCyhJnn0eZb1s6MI1wDJZD8GhZEqOLY
	SBRrk22pWfSCrwKc=
X-Received: by 2002:a05:6000:2312:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4ed710a2c42mr4328791f8f.28.1797604707937;
        Fri, 18 Dec 2026 06:38:27 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:27 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 00/13] MIPS: fix randconfig and LLVM builds
Date: Fri, 18 Dec 2026 17:38:07 +0300
Message-ID: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063830_378196_48FB1F3F 
X-CRM114-Status: UNSURE (   7.19  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  A series of fixes found while running ARCH=mips randconfig
    builds and while building the existing MIPS defconfigs with both gcc and
   with LLVM=1. Most of them are build breaks that only show up in conf [...]
    
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42b listed in]
                             [list.dnswl.org]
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
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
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
X-Rspamd-Queue-Id: B3EBA205CAB
X-Spamd-Result: default: False [-5.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	BAYES_HAM(-0.00)[37.32%];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42b:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	FORGED_SENDER_MAILLIST(0.00)[];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ytjikwmcesx1e6nmaeeo6oiunzbbe9qd

A series of fixes found while running ARCH=mips randconfig builds and
while building the existing MIPS defconfigs with both gcc and with
LLVM=1. Most of them are build breaks that only show up in configurations
the defconfigs do not cover; the rest are bugs in the MIPS build
infrastructure and one real runtime bug that the broken warning setup was
hiding.

The series is ordered so that a bisect stays inside a working tree at
every commit, with both compilers. The compiler flags come first, because
nothing at all compiles before them: the endianness has to be selected
with -EB/-EL rather than by matching the -dumpmachine output, and
-fno-merge-constants has to be probed, since clang rejects it outright.
Both are needed before anything else builds, so they are one patch.

Then the build breaks, then the linker script fixes, then the warning
cleanup.

After this series all nine MIPS configurations build with gcc and with
clang: ath79, bcm47xx, gxemul-malta, loongson-ls1b, qemu-malta,
qemu-maltael, qemu-malta64, qemu-malta64el and xburst. The last three are
generated from qemu-malta_defconfig and the le.config/mips64.config
fragments, so they have no file of their own.

-- 
2.56.1



