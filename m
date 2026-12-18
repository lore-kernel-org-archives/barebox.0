Delivery-date: Fri, 18 Dec 2026 15:39:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7n-003Gfe-1v
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0778C205C52
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Fjdx8pEO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jn0Gxxjn;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604795; a=rsa-sha256;
	cv=none;
	b=bhwokd0VKwAN0RJVb2wizNvniNYEeE+JiDeKquTYGn48oLqDQmGU189DFs4dgfj7OlB1bv
	QRkitAEsL5EC8vSQ9oGb2uLchggUT109eDpOwR5Qv9VBQxEj60MltGZ+ZI8htLLDjcXP0u
	aCdoA98QbZ3Ah9HHUjalR+WCgPNNPDL+kT+Pp9HPfeGJntJTnLPUyBOBHS9zD1cnEDFUIW
	YD6hgG0gNrcTG2fpz7sxEmER5FfRtIE0bwsiKhY8pFaIaoY0tsuoiWo+KE5m5mK5fnE+i0
	MrWCXbXs8uQwz3tBmwc8wJ6im84aqC1CpT4sheWkU3b0y8UALJT662RuwwVlgw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Fjdx8pEO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jn0Gxxjn;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604795;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=9OMWi4EaWTbZVhNFy5VgTBoACpSOwobfacMOeQ190Ts=;
	b=aqe+hePzXTZmhh5rvPsDw2mxkQgnXmntPU/tbGiud3mZiPZKU1yqSAVKZoRlkgZ2jdaXTU
	3TT0JG4HXh9GLEUar5A1MCR94O4QCy+g4JLEoAfJzPOYjJgcYYvF+nT+NVT6s6gHlXwLJm
	CaDCCR1JlGaWk6q6SkKrMT+q07pAm/ZN0GFxt6lrCiK7wSjiSCZ7Crtj+v9mHuIXGRaGgN
	vzsHlGlofyCFZZhrpbKU7fVO0lQid7u5kAuViXRGR2BaprlfHDGsK+AkadJsw7WOimv5o+
	iZRM3K3x5xr0Gt4mjZGYYIisDpz0U+cn7HrC7DZ6QQHLEmcTo6/Ukj2ywKC9KQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9OMWi4EaWTbZVhNFy5VgTBoACpSOwobfacMOeQ190Ts=; b=Fjdx8pEO4jnc6k
	PlqwmuAoMcHSgFor62RxxUvMYmwat3Y1jy7ANusuqFQF0IQ8689sVLk0Rp4UQztqLzEz5rMhoJD/5
	nNtMvFs8WrCOoLhRTkvwHWYxxhL6oJPtNUJ0B2YSnYD+zNfpCWHNxFGTvI/6U4Fftc5Y21bc59bDX
	jntjZwOuq+eZh9u1/eSuLwD/lLGlNwtmbVsPBLkgWqEu0erqf7fV67GQwQ5Jsd6w1ZjbR7YnBqsNI
	tNJmzsxsP/huCjfCyTYKSTWzfbaI7Pspuz2agFf/13PljUFVTeoLGqvI7xEr7oWAYwWb7XbOJQ16f
	bNdwDqfEwjMS+AfzPaHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6f-00000002nRC-0wgK;
	Fri, 18 Dec 2026 14:38:49 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6b-00000002nIs-3Mp2
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:48 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1101081f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604724; x=1798209524; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9OMWi4EaWTbZVhNFy5VgTBoACpSOwobfacMOeQ190Ts=;
        b=Jn0GxxjnhQnA1b3Ij0tR9ZYwVghyVjulLS4H+7vuU27VMr4FjHl+Qp4RRV9APlZd5P
         x1CxjtYf3KCH3fkwH9EjHdqvQ+RrJRX1pA91ptHEPxVPHb6mMnMPo6wEzTvFlq//nKLE
         o9+QHNch6lY9nkNZJAALEsmrtNJo+RB8QOL5xvu8BkxH4z/+Jx4YZotJFK3f8tl418MI
         EPuEFAywLDKWQPOo/EH4W5AVDT0d/zv+5RhSd+Cuo3m+RJmar9GaK6F2YwzoRsx6PYUr
         92tLsDN7K2lZpf8lO8dTO3myxWeBjMrxlVjDPJxp1/myUwPJY5wOHLtA1z1JVv0C0RFo
         r+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604724; x=1798209524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9OMWi4EaWTbZVhNFy5VgTBoACpSOwobfacMOeQ190Ts=;
        b=WkkNjIphQP7O38LdwzTpbjz1MzTvJsGETSGKRck8bhluSrub2mUivRQ1CoKFo5qL5t
         s+1Ts/c2P8umypuH6z383zd14fIr3eqLB+/2mjI+hnqNvX6V7OftANaTwb7qRsfbVXsV
         OB6FPHJJp3+WaTg0vu6Y/z5wzAnegmypb4b53IWCgr4bocZuqb+QC1F+Dh/P5DTe2T51
         cL6xSIV9uBxb2ELBeb4utH63dYDKwRzg98Eh14mv0+j5W3WR8XNIMVnlvekV7XxSsV93
         pExMSC3to8fah710ST/EAGX/xEQ59R9YSWtquseM6xS8l3WcVVr8ZvJheIx5igYvir0a
         xVtQ==
X-Gm-Message-State: AB4q+uGbzHip898z065fZ3z2QCZZq/kFKsL9lMDl/Oj8M9q9c3GYSXRj
	lMossVmQFEqlCSGTMMEea1kAD972S+izqNEgzPFodWiMEDX5iYu6s+lsq7B+kNJX
X-Gm-Gg: AZFdTZfGzwK8f/t32TukmeTEXp1XrWREFlirwKH3ndkvmLCpaIgJUWmHqMBAth+YCX2
	Bx17Tqe9NVGsX0Ny/uzyy/ewV6KPXQDwiX9bhwih89WkFVipErABeg5mCqv6z1utOR2ycrwg04c
	rPpJnkJKz1mVboZoDPqjaK83zSMIP/+tLYPPCug76gialI/ftPL59Jki+TSp22f42hhzySz5Lt+
	4F3dmb14fFtnCw4KI978Ey2zY6rFgWcRSgIEA35KhRE7pWfxBfDK3TEjUA0vrAZBD2IE76r+vGe
	bqge26IaaL6dZwkrxAgOv7Wz+5bm2hscjYWdOc4N5c8vMzs+HkoaIhAiNYW2tSKjL4I1czMGRgQ
	DOV1bfZkQJOfKzTsYHc4FzYgMSWfd48w3KJopAFhEjDEJZUeNKUTBrMBAwBi1NY6NhzPwR5o2KD
	bWfFO6bc/oboluKo6ldov+OgIU6hNjEi2H3sXXE2pCEEqEM8a6VE50VB0j+0KeGQdwoziIScXR5
	AuV3rS+pAp/K/o3OzZGZ6M6e/MYlqwEI+seXGRnHdXuC57Ef51FsvnbyzFNzgekfRiT1wSvyR70
	pHHwBgXPqtvUSXtzv75r+vExGoDAVYq4pGunQesA9tXGOThcOxhzSezzOi8oHm+IOYLJxKgb9gC
	1n++XnzqiaIng+t0=
X-Received: by 2002:a05:6000:45ca:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4ec1e70a006mr7338888f8f.15.1797604723856;
        Fri, 18 Dec 2026 06:38:43 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:43 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 12/13] MIPS: print the ELF entry point with %llx in bootm
Date: Fri, 18 Dec 2026 17:38:19 +0300
Message-ID: <20261218143820.2840195-13-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063845_941682_9A450384 
X-CRM114-Status: GOOD (  11.22  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  elf_image.entry is a u64, but do_bootm_elf() printed it with
    %08lx. On 32-bit MIPS the format expects a single 32-bit argument while the
    u64 is passed in two registers, so vsprintf() picks up the high [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:431 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 0778C205C52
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
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::431:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: cif3k86cxy8ajr87gfkidrz5pzxxw8rz

elf_image.entry is a u64, but do_bootm_elf() printed it with %08lx.
On 32-bit MIPS the format expects a single 32-bit argument while the
u64 is passed in two registers, so vsprintf() picks up the high word
and reports an entry point of 0 for every big-endian image.

The mismatch was hidden by the -Wno-format in arch/mips/Makefile,
which clang ignores when -Wall appears later on the command line, so
CONFIG_WERROR builds failed on the file. Use %08llx, which matches the
type and is what the ARM64 counterpart in arch/arm/mach-k3/r5.c does.

Fixes: ef4707f80300 ("bootm: move ELF handling to bootm handlers")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/lib/bootm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/lib/bootm.c b/arch/mips/lib/bootm.c
index 2bc8283f7d..4b34e5377d 100644
--- a/arch/mips/lib/bootm.c
+++ b/arch/mips/lib/bootm.c
@@ -76,7 +76,7 @@ static int do_bootm_elf(struct image_data *data)
 		goto bootm_free_fdt;
 	}
 
-	pr_info("Starting application at 0x%08lx, dts 0x%p...\n",
+	pr_info("Starting application at 0x%08llx, dts 0x%p...\n",
 		elf->entry, data->of_root_node);
 
 	if (data->dryrun)
-- 
2.56.1



