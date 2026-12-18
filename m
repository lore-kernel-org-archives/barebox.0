Delivery-date: Fri, 18 Dec 2026 14:23:46 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXw2-003FTQ-27
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:23:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DC2C0205BD0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:23:45 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=lTxde7eV;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Yide9PZZ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600226; a=rsa-sha256;
	cv=none;
	b=Bx/rpCOoGvBGJXl232qRja9oaUn1KdNB/Yp+TF3SFAJ6QoxLc1bcwI184bkUMydvvJ6Mv5
	QtaS59kv4ILSafo/BaOtRpwBIfMgiF6ZGAgcqgsE1icJVi7RK0jwqfxc4NGb5tKXQyf8UI
	O1QbMQqGlBoH2Hg+boQqJBlYD0Xs6yhmh2GCJTtuCssbKnpxmMfAVjYXLD4LvXAD+zhn3V
	Y06g0KYgTDVbDXa2/lr/sA7UmTJv4FrRULtRAKgpOJ+AVtTkrZPcyfGLN8ZBLTDF4T3Sqg
	jAsKLdiNbc0lPMjvLiHzEok5/NUbK2Xycb8DvnYv3WZJMTgkMtgKV7STt11Org==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=lTxde7eV;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Yide9PZZ;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600226;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=;
	b=BZBT9nxavf5FmZFVG+ITOLA71jZ4xc3fMDrAO0/aZfm8cAhFsas+qVk8sJ1tHRiuOKCS4c
	oW9towO32PFMBbxI6O9Ai9IWc5vCQEUzBfkTYyJwLu2URoxq2bKrXYA4XBObjBfBux+VDO
	OZDqHfX35nXY5mHaORDzCug8JFBZb9ET+kemdcyoqgiGL25P1bndnmeefE9gbwiWYnsAig
	/bVXK7zO4WBAPywoK2ZTFw9ZL2kvo3Kn426jF5xeSCpXf0VPSpigmvkRAnu/StOEQlSWze
	soqB3yLmBhU6hmK5w2AFAk0M1CVFuYg913lWtZbL3D8Gj0ecSVcF3E+4XdbPUA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=; b=lTxde7eVd0Tvd+
	Bdrl3yWmdS5ou1A2sHqgJtkx3OgMJV12uGNYWbTog0NMwmW7M6KU+d0lVEpktSq21tCcjmtFohgkW
	F6x97PCB8ZRt66J4ApHLIqES65AtD31lXz6N1RgSXWqV0mpBs47HaxqahX2pZ7e5uvbbWb0CuIEqM
	NkWCtNc9U5ALWYUSGv7I6mwweFar/zuLWDjUMYQZiQgy2QdrwzVgNoj7VlHOerU9dy5cW0ZUZzSYZ
	N3CO0Jd5hcRE3LQ0oLmY5b0BZChAJFnPorf8TSRw/RaT7cPDBoFO1EtbSXrOKY+PoOTxIQp69ab3J
	rfKI33OxaiOUndNNIuag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXur-00000002Yy6-3lxe;
	Fri, 18 Dec 2026 13:22:33 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXup-00000002Ywk-1riP
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:32 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so506739f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600149; x=1798204949; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=;
        b=Yide9PZZwfZBB+oOfEyRchbTWoTAoPsDTmoew2kbtJpd86N9oOcaZWA0XGJbgGTO7q
         4132ALUDsWx40Vi359Kii6H9KUKhZ8x0CMlQ93tY4U2duNT/IZNDYuz/lKb5RugpduBS
         86l71Bn2ApcIueT5twNmBzl5rmzermuIGcVjx/KPiQbks1ZMlFskJJB0WI2BGCY1F3kM
         GtfYKnB62Ddh5on05hAG0vOnHqsA+kCXg6wZFBFVtIuUQsItdYHM5M/5jw7pkcg5CWHd
         g3sBov52AnPYFM9nyBl8CpZSAczBfuoXqTXB2FE8rHKTZkVdm6TaoTkEnLCVMA8Y3QJS
         qbGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600149; x=1798204949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=;
        b=YVNoUk49BlNYoSD1DDF3JPmUrXsq4juG/hqzCxEVpaRjdKXqiOVkbbZWuAT33pkXTc
         bSuNFIhb0hOdLkS+Lx7dh10/RJu52XeYh2x2+kOzNxzSXDoaA9DCDks6vlpON5GaAw9D
         CVha5fxJ1BmutyfzzrK5pJIFMXpVaO84bVFZuUxzRab2OGiI1SrBo8HoezQ9wLVkAw5a
         kfzI+eCq7+FswK9wypbLNHeZuvOwIDgARkRgjP+cd9NkSGU7NQBkVq+vIP7gpAOz4D2O
         BCiBAartG4KygHFOC5CwC515qD+mBKbh8hriJbZEbIiRqbbXXX2gJwXREsl6N974WhPo
         WEVg==
X-Gm-Message-State: AB4q+uEbk2/cDH43GmPZQCtqpWzz/OnBScZLyqHqn1jgAUp+RdBHBqzU
	NqEUqXyxkLlnB1gMTLN5oS96V5zXve3ymnyJEAV6Ji/eMCZZ8xcJ6DA4F5mF2K/M
X-Gm-Gg: AZFdTZeBlp04FcrzUVALNB/aHUWStrPwtZXCnIbB94StTGMxuhNlWoV16s4Oq/HyqbI
	lPiyJieVPUBDQ48ii8a+gESh6IMCXp6ZS+KRcK21PDbJyOSIvicIjvoGM1MmLwiiHnMhSPzzLkc
	xaY9YdT2naeePrYUXZCO4mVjWwospfHONxiEbv5DlGQlsA+fXpDDGhmuHZCGQA11PRK34/h5X2/
	TlAa5GsFUsgfuI7SV7MVe9NZ1X4tKDyiWYN/QRRgRtk/yW1puZJOGlIdyp27e/jUxQsKjeoC5yF
	715PwPvdGEHHHHVM8bEld5hjduJSd+ZHkmmy2Quu2hZuzaSHo9H/H5j4XRREnIO6kdpTG0rEvFP
	RU8k6tAr9f4KhlSJWXFqGyQGoW86uHhtvLkhtJrQ7sdtkSob9orYjvrYvOt36EiaIkEj0SYE/lc
	ImveEhkC29HxtzTAQyo1y/AnqpoP/1vExwVgqvU5TncqOLB2P8fZ1PearaS0lKnvOAd1341XKUk
	Qcr31e1YBHXgKd5VIdzzJXVzg9E+e1fjpo6xHFl17T2KQbJ6nry/gtK0KIVykzJSwUbRiGPtTN9
	HikxL785Le8Ytz7+czGK1CNjclfzq1YpSat3Ednnei9Spmd0sqKYHQVf2JWBlVrFfed2eKJVAWO
	14RvJ+PM1H3fj6JA=
X-Received: by 2002:a05:600c:3b97:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bd9df4b3f1mr92828595e9.4.1797600149329;
        Fri, 18 Dec 2026 05:22:29 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:28 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 01/14] powerpc: remove the __arch_swab* and ld_le*/st_le* builtins
Date: Fri, 18 Dec 2026 16:22:07 +0300
Message-ID: <20261218132220.1828138-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052231_490675_4ECE94E2 
X-CRM114-Status: UNSURE (   8.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The architecture specific byte swap helpers and the little
    endian accessors duplicate what <linux/swab.h> and <asm-generic/io.h> provide
    already, and arch/powerpc/include/asm/swab.h only exists becaus [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:435 listed in]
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
X-Rspamd-Queue-Id: DC2C0205BD0
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::435:received];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: fqwtpgejzum3a7r4usoo4e1nbhcmzydr

The architecture specific byte swap helpers and the little endian
accessors duplicate what <linux/swab.h> and <asm-generic/io.h> provide
already, and arch/powerpc/include/asm/swab.h only exists because of
them.

clang rejects the 16 bit variant of the inline assembly:

  arch/powerpc/include/asm/swab.h:68:19: error: unsupported inline asm:
  input with type 'int' matching output with type '__u16'

Drop the custom helpers, so that the generic byte swap and I/O accessors
are used. The 64 bit byte swap definition stays, 32 bit PowerPC still
needs __SWAB_64_THRU_32__.

Ported from Linux commit 716821c9438b ("powerpc: Remove __arch_swab*")
and Linux commit 0eebf9b5d2da ("powerpc: Remove unused st_le*() and
ld_le* functions").

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/include/asm/swab.h | 68 ---------------------------------
 1 file changed, 68 deletions(-)

diff --git a/arch/powerpc/include/asm/swab.h b/arch/powerpc/include/asm/swab.h
index 110488e641..ea9ceadb9d 100644
--- a/arch/powerpc/include/asm/swab.h
+++ b/arch/powerpc/include/asm/swab.h
@@ -17,74 +17,6 @@
 #define __SWAB_64_THRU_32__
 #endif /* __powerpc64__ */
 
-#ifdef __KERNEL__
-
-static inline __u16 ld_le16(const volatile __u16 *addr)
-{
-	__u16 val;
-
-	__asm__ __volatile__ ("lhbrx %0,0,%1" : "=r" (val) : "r" (addr), "m" (*addr));
-	return val;
-}
-#define __arch_swab16p ld_le16
-
-static inline void st_le16(volatile __u16 *addr, const __u16 val)
-{
-	__asm__ __volatile__ ("sthbrx %1,0,%2" : "=m" (*addr) : "r" (val), "r" (addr));
-}
-
-static inline void __arch_swab16s(__u16 *addr)
-{
-	st_le16(addr, *addr);
-}
-#define __arch_swab16s __arch_swab16s
-
-static inline __u32 ld_le32(const volatile __u32 *addr)
-{
-	__u32 val;
-
-	__asm__ __volatile__ ("lwbrx %0,0,%1" : "=r" (val) : "r" (addr), "m" (*addr));
-	return val;
-}
-#define __arch_swab32p ld_le32
-
-static inline void st_le32(volatile __u32 *addr, const __u32 val)
-{
-	__asm__ __volatile__ ("stwbrx %1,0,%2" : "=m" (*addr) : "r" (val), "r" (addr));
-}
-
-static inline void __arch_swab32s(__u32 *addr)
-{
-	st_le32(addr, *addr);
-}
-#define __arch_swab32s __arch_swab32s
-
-static inline __attribute_const__ __u16 __arch_swab16(__u16 value)
-{
-	__u16 result;
-
-	__asm__("rlwimi %0,%1,8,16,23"
-	    : "=r" (result)
-	    : "r" (value), "0" (value >> 8));
-	return result;
-}
-#define __arch_swab16 __arch_swab16
-
-static inline __attribute_const__ __u32 __arch_swab32(__u32 value)
-{
-	__u32 result;
-
-	__asm__("rlwimi %0,%1,24,16,23\n\t"
-	    "rlwimi %0,%1,8,8,15\n\t"
-	    "rlwimi %0,%1,24,0,7"
-	    : "=r" (result)
-	    : "r" (value), "0" (value >> 24));
-	return result;
-}
-#define __arch_swab32 __arch_swab32
-
-#endif /* __KERNEL__ */
-
 #endif /* __GNUC__ */
 
 #endif /* _ASM_POWERPC_SWAB_H */
-- 
2.56.1



