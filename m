Delivery-date: Thu, 17 Dec 2026 16:43:09 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDdN-002wbW-20
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:43:09 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 008ED201F7C
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:43:05 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fHUFsLYf;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sDqz58oW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522185; a=rsa-sha256;
	cv=none;
	b=BRXWO8+KieMld6ISVKqST1z/7d8DqeyTaSJsY3e+3O+Ik1aBTU6QE78uV+1Op+m6DY4rXb
	Rf8+48mgA+nrxzgsyjoExZIWPikz1TDtBAcMrhew7v/FWz+sJEcC24KuXqZuPPsTy43J6f
	VbOBm1zRTqqSO37rE8OG9ixX1vkICPofu8sq4VzBzFTKPHh8//LfrKSSFsYnYqgmI1GHkL
	c6tBERlcRHSK/kol2i28B8O0ttC8ZOoatMqm3+fSzHXt9FFPn1bHM/rddaDyO5ZBqSik0v
	Xc5JhHWMScjrCI5aCd0dtUHBxnCWXdo/kcViHvWKO7odrJVbjnZ56IucRxORlw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=fHUFsLYf;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sDqz58oW;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522185;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=;
	b=T8GejRhIF2uvstG6LrgON/mMuzMctcHwUGeQ++HQ2kfFC7SWLKSK07Wub881CtT7auGEuJ
	OdafQe+3UhZumZAcfosAVUAWttaUmspY72ZyEnyqjfZ6Ed5LBZY0IERaOu0isxH5jZm5rV
	cTSv+VNsAwNp+vNkp7wDkclmREZKF5V7pFOhqmr7zg4hGHcjvBS1uEgx6/tsWmKD6hdSNL
	eJfrD/XZ/5bkxm6uQvqYZiUWTGBo4C95z6LHDB9nWEn68fiCWYaaxl4i9s7rE7Qf3Yd5do
	06u7eKq+Db83oO8XL/V2JGLIxYX3y5gfCi9Cq/jYoZHgA0Jsrn2iHRFRcmbX7w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=; b=fHUFsLYfXw6YE9
	FQGOP6Ft/ieaHyz1xuRdZKYELUVEcvWan4QCerh/KBLicENnB4ovw7YabbHZoOMVWlbyTZkylb99i
	PiEedDMthuN1mvaout4K18+r1ljQfg/B9xfIKPvMb0holRgKtrdcTvs95O173LWDZ9qDyO0Ax6kY6
	cXOA4Lk+DfivWHccW07/O5ktGbf3wEzyMPxqCQxi8Q7MBNAjC1Sb+rW4KOJDbwqYF/Y6CosHlN/Wa
	i0y2wp6DUp7HjjWLYdWFipEcIY408lgS8R0n8W5KxmRFgaTOs0QqCKAdoiOBNj56fTU8wzcqCbaSD
	dhLfaeLEEKSf/v5Bi+pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcG-0000000HEC2-3XGV;
	Thu, 17 Dec 2026 15:42:00 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcD-0000000HEAP-2qGb
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:41:59 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7510835e9.0
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522116; x=1798126916; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=;
        b=sDqz58oWtPx1i9sfKMxaGnT/23ZJfk3dDf4yipr4GTBAQ8LIqaGsHt2FWnr1dp5eSy
         sZxEzilBTYbGvfLzE6qPA8pf6j0XQ/3dBeuzfZieOKZiZDFHjTjtsTrEgwz6MvC17eFl
         tyZEWXphogiY51ZmSUR7dFamHFMwJzjb8v1vhunlrNkMgnu1etA0H83S2t1E+mOY1kup
         qVzUIzL1Kedhuyvx9NMbRYDsBGSMeHKj2xuZPAyn7nYi6bHYmVhC15vrR4f3UdN6pptW
         ysLer9SYqaPOVyh29VAwQ+eYJMhonwlMXebYEEWyqJFOHA+e+Uk/sVv1TMtCgPWH/QTx
         zMAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522116; x=1798126916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqG8Ut4Nn+RTz9ub5WFHZoE1ijHA0OODXz6Q9b9qdws=;
        b=qCNWR4kNN6GWTl7vIdroEkFWM+sMOiElBCQs1ECw2pLWzr3vjJEZUinpNdQ2DQVgDy
         ckESxwDEeHjvG9rj+AjLTsOlwvtMKamDizU6AO/N2uTmDz/OpmCzD5jD2lNzHPqaYTkA
         UjTy4dWTI1D2ZAVEwTfUd1deEaa91UylTnPRDEnHweAv/Kt07MqGBqs0KaUTpNFj95i3
         UaU6tbfPMNkDNVcx6vzGR7n7/O2Wj3gl3iQxJy4qDmZtvvwfooJIpsHtjHtHY+F1sb5x
         b5QpikhJF3Of98H5vmQPHTHwkni1677rAwU5Lul2b/QN+YUFBdZ/RD9Ylr3mYrs/ZbRq
         eLzw==
X-Gm-Message-State: AB4q+uGUFkzS5gWgFBtAxl2Qd02PS6ZldrKyl9mPqNpR+cEXIlzuKhCc
	eaZxux7oFCuLzuoaJimu+xerHeTSaNmLfiA16dP4NkH9jRc8IKdqOsFwseupiOhx3DA=
X-Gm-Gg: AZFdTZcEwock7Wx3sK2pJ5VoK+CVHTGasZaZIqzmlxSq/JCRwVza+e2lPFOgYxwGHfv
	RjHOAEhARk3F9St7FGBbgMUmXXvR1sZSMv2syX3QfmGvK4+wF5YqOVk2JpyhzPcdYYDGA5BgyWl
	PLVUhVz+i5W4Y/sa1rV2D+yjt6Jl83JUnJpc5/rD6ZTwhQPsjlJLZucuMt7OBVdqkAHwd9rOUya
	Wnp43QwGl4TkNaASpMMQyQn7FnRhqmxiYkmefEsfzcT/O2j+iTr2e8U+PqwQ322olHAtYxbqfJH
	cZ6WZRoHMYJWxLnrl4rnHbEvQ4uq84OIurVRVIdGmach8vncj4X3OSGsLQAy9bGhY35sBSreB+c
	/DeuTd8h/Q2fWp7/oo0BVBBl2hFSmec28dmYPgdODkGqGm8DL/NxKZQj1o6ubUraZS4NXVIU0va
	TneXPko2SeNovTaY3+tXLLYPpSapg0bH439S+/Vwkdrrf+ABqZLr4CZhhUv4D3nkDly1ld78kp3
	KfAzczUqH3ojzpR5Dr/ZuGJtygSFnAjgLs6u+WUp71TJG7BbZHGpA8urmns14Z+aRb9ihcjSaFS
	oWfCY2iQsdJDxCnzNObghjHHUFB1/GPYOF1Ag/qVhpWeSmtNczpw7ysqKnkVTPRqBL+uVPYcL0k
	2cjgoN07U0lXxIq8=
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr41736845e9.3.1797522115499;
        Thu, 17 Dec 2026 07:41:55 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:41:54 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/9] powerpc: remove the __arch_swab* and ld_le*/st_le* builtins
Date: Thu, 17 Dec 2026 18:41:37 +0300
Message-ID: <20261217154145.3859463-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074158_034851_67356F1A 
X-CRM114-Status: UNSURE (   8.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The architecture specific byte swap helpers and the little
    endian accessors duplicate what <linux/swab.h> and <asm-generic/io.h> provide
    already, and arch/powerpc/include/asm/swab.h only exists becaus [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32c listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 008ED201F7C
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32c:received];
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
X-Stat-Signature: 5gkcjepebgd1km1gp3596gdpfjxmif9g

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



