Delivery-date: Fri, 18 Dec 2026 15:12:57 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeYhd-003GL2-2N
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:12:57 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2A094200100
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:12:53 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="hH1r/jum";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CQkny+FJ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797603173; a=rsa-sha256;
	cv=none;
	b=enc2SX7eeV4zZVRhOzpAAqPlDTbvMsMw5hvVWjYiM7UN1Rx3Xzp5OKpIfouOHvvyCGzp7L
	GCXvrKEaqE39NxekS1tHRBcLcqbaPtRGhwfabFduEofhxQJ207Ft6Ua9SZzr+fwIuqiJis
	/PzgSyG+CZDeqpV9MJa1SGLpSjMc50gruZqgcFSzWI9buas4d0WF5VqTz1MAfS0nZYt0w5
	cxvj1PXillPHO+itc1WwsjH2uqr+VfYUQ+yIGg3A6oCH95+w50N95ZVj6iuQ73zZHnyfht
	GtyWj1PVud4Ra1n0VexTpw8p26zadwd8hcPZNNyBlPzHXnf3sGFg0zpZwW2A/g==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="hH1r/jum";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CQkny+FJ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797603173;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=5WIpghtJeyeyfI04K+S5e1ByVB2IQ7qwZZ61oU0x35w=;
	b=RJzuNV9bOWPozwcycP3lqYlQLXg63AdNvVE0gjcFLZ12lYhnxE7ucuJQgGTPTzNiiHlnoK
	RXuD6HuNCTMfiUZCUCfWDNTKDvOIaE/QdlxYx15euRNOq0BN8G5yO4Y54drQiZ0Ok/2AN3
	zXV+iO+B8+P2cvFLwhT4N016u2jfTLS+JXiQVZT5+PfzzUnnRwKAKdSUHfOx4xxusdvmZQ
	tKcBxESo1viV2+bqHdJsYRr4wL0LHhyAJDnhP2nXmX5zKeR86p6ybygHAW2m9GeXSoK993
	N9oda7Mj+sujBmanrIQpgD/dFkyz2V8WFb+8Aauc5ePkyJLrjpBDApDb/GpeKA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5WIpghtJeyeyfI04K+S5e1ByVB2IQ7qwZZ61oU0x35w=; b=hH1r/jumgV5rvD
	la0m3lN9eTTW8BgiOOmzUfJutwxa4gePdF+x7bn9IJRYlsKNU4SOMrlOgG90TMWhWUWU8cofT9Psk
	5gOeOQ6Sj8vUZBS07xRUkktiFeFCriXr7U8bJVHIUvCKteDKBa93p1qGKkxs9zBH0xbGPXRzvUWUZ
	E26U60z+U84GqhM7e8AJdfpupZwOQyJT7zC3yNm+gh8ovFqrm9wG5OGn6v50XkpiguqAE3WOwS7rR
	UUNdyroQThdU+j+Elz4tE/WSuSkCf5LqIo3O/ohSZ8TQzVP+TfsJ01WOi2onwLH9HbmBx6aZ8yy1v
	fGHpIK3eE80HVbccwE4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwY-00000002Zrf-3Zc6;
	Fri, 18 Dec 2026 13:24:18 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwU-00000002Zp2-3199
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:15 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so508031f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600253; x=1798205053; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WIpghtJeyeyfI04K+S5e1ByVB2IQ7qwZZ61oU0x35w=;
        b=CQkny+FJVKwcUMPp84Lp6Sry0Mt+4euVK1R6iJ6ShgmxmXDt3ig4onUbUs8K6J3GFk
         YwVXicaeMC6akSIBbyYTwRUvGfvLgcerTQrXcYT6hiMB/dmrKptm00u6t1sHFWQltZJD
         Oxnd09SCbjr/26H6iSK1vjCkfVFsIpBIedg7O2/jKPqi6D8o7EkwdVLnLEM9xTRWx6Jp
         lxT0Oay2lzFh+Z7Ft1SuEQEFPhooflU6XOKKWpZL68p1SdXvpBNtlRi/Qza2XCeglbSQ
         V4yPXjuuSmkZgsNxpyHADeGAKJDLLHg19qY6IeVuCu0WoLerVC+pZ73fsBSX1LVJe3mm
         P9DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600253; x=1798205053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WIpghtJeyeyfI04K+S5e1ByVB2IQ7qwZZ61oU0x35w=;
        b=EyM9IfGnLif+SB+ur8/hxsXTJY64hzo4LcRmWN5Mx0QGGt2EpK33FvN9NIvxqrFG+A
         4CJ1rubmAC/vSQPmXZrs8wXMbfwoyAetq+HbCEm3xcj/m4da4D+HRKjlvog12FfBug5S
         bxdQJgcAXX7PRam2kSVt4P4OgQAs1D8ZFFoWAFGqlln9cowa2jB6W6r3noTwSSW2hFBX
         6sO4SZf83n5oy5l9+9lpo8ylUkU51h9be26hfN/4fMEnUYOWB3F9SW1WEd7e7m/7zfLa
         GZyYShqKxhueUpOkwVz4wJYZ5uxgdzc79EKjzu6xACVUw3Cfl5/5MUVcfzhyq305cf85
         e47Q==
X-Gm-Message-State: AB4q+uFygrcXxETpP1tphm54lRiVFT5WLJV+TrG/e4GKC5ltwxlbSDHr
	9yXj2v8js21ZavzhvJbdI0GK4OzRcp5BidMhYjyYEshJ4kT7CGWkhRJ1cuX8K99M
X-Gm-Gg: AZFdTZcR0ntlG0cfymtXqYmgPzPJBx2O65cjtG3EdWvUJ68VS60dil1TPZtfnBOG8+p
	3vFyN8C73rjSlEZWEONBdjOQv3J/SzOP06GulaBahxG1fg7s1W0bvpjDgLKj5W8aSzVjhInSk3i
	PYEQvOQpYGfaxccPYjfv/hfqukxbYPj+L/jaHRtmlPSlQA2cCNDrvcxHFhyUIGQYwHzFy9BV9KV
	y2PBC0cjr9uG46H/BpIi70C9mtzsMcjner2fQBf3SyUbsZ6dpjzrr2ef2Ne+ahWtzACRJlsa2RR
	YALWzQZ/p4s/0YRHEAocL1AuyG6ERgwlHDVeVHGqi1M7NbWRYeny3TjYvld75WxrXnNn+/5QNk8
	EcIis/kI+xOSzHnQQiV4CZli54hxCLu8vzRyxeeK9QPqzPWn0XZHqRK2fcVqsTt9DVED8GeUeom
	AI974ndoRPWHQVel5S+3uNfsL7FAHPzSZW1a1omY7bTwuziE1LS7RPk8Et+DcNW0EgYyjlXMsuB
	IkBF1bwuXfHjX1MkCjtvepUipYIZQ42+5GxNaHy9Yw5QVbBMA0bnDjw/P7hkhhXPshBqYuG6W6C
	lbWi0USd6wmnLedRg2nwuQNN+6ZN8x4gxqiv/H4dP8r/lhWaE70gsum0GxMBM4eExDqzGuQz1Ac
	5JTY8VF3JT0xKKbINqONEqU6cXJehpKRNhWtd
X-Received: by 2002:a05:6000:2001:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4ee1de7eec7mr1218167f8f.27.1797600252929;
        Fri, 18 Dec 2026 05:24:12 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14894383f8f.3.2026.12.18.05.24.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:24:12 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/6] lib: build the shift and multiply helpers into the PBL
Date: Fri, 18 Dec 2026 16:24:02 +0300
Message-ID: <20261218132407.1828293-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
References: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052414_774178_7685A2CB 
X-CRM114-Status: UNSURE (   8.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  lib/math/div64.pbl.o is part of the PBL, but div64_u64() shifts
    a 64-bit value and therefore needs __lshrdi3(), which no PBL object provides:
    the PBL only carries ashldi3.o. Nothing fails today only because --gc-sections
    discards div64_u64() as long as no PBL code calls it. The first PBL driver
    that does 64-bit division breaks the link: 
 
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
X-Rspamd-Queue-Id: 2A094200100
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::431:received];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: oob8aoofqm9k58ss9toyiehzamg1y6rt

lib/math/div64.pbl.o is part of the PBL, but div64_u64() shifts a 64-bit
value and therefore needs __lshrdi3(), which no PBL object provides: the
PBL only carries ashldi3.o.

Nothing fails today only because --gc-sections discards div64_u64() as
long as no PBL code calls it. The first PBL driver that does 64-bit
division breaks the link:

  ld: div64.c:(.text.div64_u64+0x118): undefined reference to `__lshrdi3'

Add the remaining GCC library routines to the PBL so that the symbols are
available in the same configurations in which they are available to the
main binary.

Fixes: 251b2b17b35e ("lib: remove duplicate __div64_32")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 lib/Makefile | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/Makefile b/lib/Makefile
index 5c86f4ce01..aef9add482 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -106,7 +106,13 @@ obj-$(CONFIG_GENERIC_LIB_ASHRDI3) += ashrdi3.o
 obj-$(CONFIG_GENERIC_LIB_LSHRDI3) += lshrdi3.o
 obj-$(CONFIG_GENERIC_LIB_MULDI3)  += muldi3.o
 
+# Keep the PBL objects in sync with the ones above: a missing line only
+# shows up as an undefined symbol at the PBL link, and even that can be
+# masked by --gc-sections or -pie.
 pbl-$(CONFIG_GENERIC_LIB_ASHLDI3) += ashldi3.o
+pbl-$(CONFIG_GENERIC_LIB_ASHRDI3) += ashrdi3.o
+pbl-$(CONFIG_GENERIC_LIB_LSHRDI3) += lshrdi3.o
+pbl-$(CONFIG_GENERIC_LIB_MULDI3)  += muldi3.o
 
 UBSAN_SANITIZE_ubsan.o := n
 KASAN_SANITIZE_ubsan.o := n
-- 
2.56.1



