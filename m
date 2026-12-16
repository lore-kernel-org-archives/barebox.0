Delivery-date: Wed, 16 Dec 2026 11:13:33 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdm0r-002WjT-1V
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:13:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BA849201898
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:13:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=H7HytqcF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B53C6moF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797416013;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Sv5sGbaCobCDHtQI4Te88u4VHYuzjp1Dkn6SjPq3pKI=;
	b=HbN/ev13AIKOBM4j/xcqK6dItkPqCwJYUHYo1SxHt6imfJS1Hk3/jABfE6xMqWMVUEqVHm
	1i3+uRZJojaswN+L8q3t771XpEptN8UUUHbn4jVGwHIDPL2Oog7kEryavtIsTeNT8fFYmI
	0qK3nhjQGvpYmYVGlGFf4TBRN4XAL8liW1pQxC9xgKKQPVoq4r/BpS/aazNX5/MXawN3Ea
	HDxuRxRuTjrr/pphsF57qZj+am4eM/C6YvDivIPXvoZys85drYlgHhsPTdPuC6BB8mRTMz
	HJWq1hUTUFy/dWUl+AJGXBDz8lxvOSU87kQIkSuwBAcErdHwwuxOFsu8m4s/kQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=H7HytqcF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B53C6moF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797416013; a=rsa-sha256;
	cv=none;
	b=W6chwmhOVghttzRhBwZ8JArRf9atJ30+3SJss/5t/BndY235XUhczNxvyz5akW83si/0pS
	yjPzd4yzXlWzEHVIYcnGbfh5Hc3OCxE9cvbej64EqKqE0teFocoBhvirB70nC/XP5pMQB8
	CetCz5z0G5na+M7gdsijruzoxEqnIiTDATRdI3Mu8H3l/8bwuEeUf02iMfmFXfk9dXN5GZ
	PEMUE1jBrV3sC1YnU86QKY6I0RzzFC7vjPkLB7/iMU+7HKmpQgKS4RMXjCStjIqPb3TG3D
	pTHkCGD7/LfZiDG2ltWF7Qu5ltoZbg10JlkOHU/fiZeRdC5Jv1PyimfsN/fLCQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Sv5sGbaCobCDHtQI4Te88u4VHYuzjp1Dkn6SjPq3pKI=; b=H7HytqcFss2WVtmz6266A7WqpR
	pZwL5ANSQNBlFm5N7lSKjNMig8PiI9MJBjcKA49rh9gEtL7xmFzYQOOfg9sKDQvekqBc+u2oG7YKw
	o7Vzoh4m0y3pATQq7wVFgdOM/vnTEOr/zvVV5TldYe5HBUNSEIw2HnLRRW5ks+KIcN3ldaiO7EM5n
	l1woQcdaHSJKQpOEeXT9tItTYgGf51hPXQUwr137Aa0fXuY/q3aB2+8Dn8Fz2nSNgAUZR7AYW5aFO
	g/cwYUAEQ6vdkKIvFqGoQggGodoBQXox4Vgni0Ek+/oALrzMBcSyypsFv/0P8Eo2f2CMxkYTHvHSl
	x3YD7LUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4r-0000000D5pn-3Iu9;
	Wed, 16 Dec 2026 09:13:37 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4p-0000000D5oq-0CKl
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:13:36 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso16989931fa.3
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412413; x=1798017213; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sv5sGbaCobCDHtQI4Te88u4VHYuzjp1Dkn6SjPq3pKI=;
        b=B53C6moF/QbkF+NezoXfdkXyUaT8HsIWRfvjEK0b5MKKeQqbO1QJCt2cOaqjLrie7X
         5jaLBMgbeiEbhMr93ujCXJbqrFD+MOKUZdhy8TEeHePFN2o3dnuzUhcugZrSh1EMNzVz
         coVOU67IATdhV77e45hnAyruZrfkmuQXiHJTFz+xJCe69/WsWMv9nFZJ4s/xzdEjOsRX
         McA8Udzw3TWiIrhze2fwAfMUuBjskHPsqRzxOD6ExOjJIfdhYGmwP9tc1ZL+1nsME+mx
         lyBpu4SLVBcc1sk0TfJEjocDMKbYGRMT1Pyc/ZX/Ud6UntV/jFL+jWpRJPoqetLznBMM
         BrgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412413; x=1798017213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sv5sGbaCobCDHtQI4Te88u4VHYuzjp1Dkn6SjPq3pKI=;
        b=Y+/udOAMr2oQkYQu+872Dom/zxcF5vrXMzbQPY8l6I7NiCsARIlPcLltkYmuo+NK+G
         I52AAlUL29czVhcDvHzdhu7A+UkfgvC2HejxQSH4ocOFMgRyJtB5AbyM+zYaFau7e912
         CCgJjWGHnO2YUxYju/XXtCw+ROaIkwdgwT9rSHEjqxjfVNR0ECGVnvMNAgm4mXDY1Z4l
         tkUP3iAN64qV1EUOyCOXeNN66Twub3AEe+U/ohdv1TWCwNAdhj3u1f2HaMMIYclBRjpU
         Y1ioxCZt51815O0tHvk+47RBf+Qwndkry/9zd+NwY3s0zdDaaMSMFHaNWF/x96oFc9q1
         hVqw==
X-Gm-Message-State: AB4q+uFDWfZ0EhWCX6rQrSnL1ZSq0XNzLg+koCWBbdE6F4OGyiXZMbFv
	r8Xd+83T17QXvYvUIU0BxyqWkPn8prS0tw6GBsyZL3jKQuy8lLgPPG3JWhPMv+c2
X-Gm-Gg: AZFdTZdyHXUdd8Pv404KiVQtv1WTqIiB9u5j2nBcB/eZdItHlJHcuy/WIZIGTU8bDNq
	zu+30ztHOqyXApUkW6tG4iQqYm0E1/fTXDNzKs69lpDuJCXhz1zP5JyOawJzFjLMMjH8Z1EdS/a
	FP5CAFeEEo2ZH15OIWh7tNMavlPjJhysT0s0xb93SycBBaa5x0oAicTxnRgQ8DdtP02FuLeenFS
	Ahv+5EotmsAI3IgVqtxdm2im8nQ9e16ZfpB/smemUYXMd4vBO5U1/obwua2f7mk3ZuELwyhJcTZ
	0s/S78pBw6XrJdPrU/Bt+0tv0+1IZyd5gUpzcK7q5YatkFrfI+WAk6HTw5xBSB6VxkEM/PxZx7a
	iQh+GAen/+xOzX65zWecvkHvegeALZm4JxRK4aQ485cli3GcIbsB1BTNgi3vMDG9Hnhuv9RhNv8
	Wt7MLk2n+Bwo+3F3fiPgVMmZ+YAQ7ZWcKw1oXMbzTMEUmUEUz3jRSbxosNb4537t/bhibMrZj7C
	H+4H6WLOhV8Suz8RuaqjmCQNCsihmycxYsmcWjn/dW8uCjoaHUCQ4R50Q22nh4LameYkcA7oBYT
	NEGH8XvminH1F9Q6ySuEDWtOXbZKJyEGIN6Anp1v9vquN56zLt7GaqrnTTyYAYLgado7ULylKhp
	pzfeUDXrRcazCAe8=
X-Received: by 2002:a05:651c:a150:b0:3b0:1749:a49c with SMTP id 38308e7fff4ca-3ba07cd2fabmr4314901fa.10.1797412412651;
        Wed, 16 Dec 2026 01:13:32 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de993972sm5097521fa.26.2026.12.16.01.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:13:32 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 0/4] tee: optee: fix the Kconfig dependency and clean up probe
Date: Wed, 16 Dec 2026 12:13:14 +0300
Message-ID: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011335_105669_18CAF1A0 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  CONFIG_OPTEE only depends on MMU, so randconfig can enable
    it on x86_64 where it then breaks the build: HAVE_OPTEE is incompatible with
    EFI_PAYLOAD, X86_EFI selects EFI_PAYLOAD regardless, and EFI_PAY [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:236 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: BA849201898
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::236:received];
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
X-Stat-Signature: hexzajfmq9qnxhasc8e7unit56d8cxee

CONFIG_OPTEE only depends on MMU, so randconfig can enable it on x86_64
where it then breaks the build: HAVE_OPTEE is incompatible with
EFI_PAYLOAD, X86_EFI selects EFI_PAYLOAD regardless, and
EFI_PAYLOAD_DEFAULT_PATH ends up undefined. The driver selects
ARM_SMCCC, which only exists on ARM anyway.

The rest is small housekeeping in the same driver. Two of the patches
touch the probe path: the device was published before the driver had
finished setting itself up, and a dead error check lived right after
that. Opening the context before the registration makes the dead branch
disappear by construction, so both changes are one step.

The registration order follows Linux commit c108feca0a09 ("optee:
register TEE devices only once fully initialized"). Our struct optee is
much smaller than the Linux one - there is no call queue, no supplicant
and no RPMB mutex - so the only thing still unset in that window is
optee->ctx, and the only reader is the RPC alloc path. Move the
registration after the context is opened anyway, so the ordering does
not depend on which fields happen to exist today.

The last patch adds the license tags that avb.c and avb.h were missing
from the start.

Alexander Shiyan (4):
  tee: optee: restrict OP-TEE to ARM
  tee: optee: sort Kconfig and Makefile entries
  tee: optee: register the TEE device only once fully initialized
  tee: optee: add the missing SPDX identifiers

 drivers/tee/optee/Kconfig   | 21 +++++++++++----------
 drivers/tee/optee/Makefile  |  2 +-
 drivers/tee/optee/avb.c     |  1 +
 drivers/tee/optee/smc_abi.c | 11 ++++-------
 include/tee/avb.h           |  2 ++
 5 files changed, 19 insertions(+), 18 deletions(-)

-- 
2.56.1



